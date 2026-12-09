require "vips"

class OgImageGenerator
  WIDTH = 1200
  HEIGHT = 630
  OUTPUT_DIR = Rails.root.join("public/og")

  # Bump when the card's look changes: social sites cache a card by its URL.
  STYLE = "vianesa-1"

  # The site's own world: red wool, gold numeral, the embroidered band.
  WOOL = "#A3121D"
  ON_WOOL = "#FFFFFF"
  ON_WOOL_SOFT = "#F5DCDC"
  GOLD = "#C69A2C"
  MARGIN = 80
  TITLE_Y = 150
  TITLE_SIZES = [ 66, 56, 48, 40 ].freeze

  # Gloock as a TTF: fontconfig on the server reads it, where it can't read the
  # woff2 the site serves. OFL, see lib/og_image/Gloock-OFL.txt.
  DISPLAY_FONT = Rails.root.join("lib/og_image/Gloock-Regular.ttf").to_s
  # The running head's repeat, pre-rendered from app/assets/images/apron.svg:
  # Active Storage blocks libvips' untrusted loaders, the SVG one among them.
  BAND = Rails.root.join("lib/og_image/apron-tile.png").to_s

  def self.call(post)
    new(post).generate
  end

  def initialize(post)
    @post = post
  end

  def generate
    return url_path if File.exist?(output_path)

    FileUtils.mkdir_p(OUTPUT_DIR)
    cleanup_stale_images

    # Write beside the card, then move it into place: the file server never
    # hands out a half-written PNG, and two renders of one card don't clash.
    partial = OUTPUT_DIR.join("#{filename}.#{SecureRandom.hex(4)}.partial.png")
    render_image.pngsave(partial.to_s)
    File.rename(partial, output_path)

    url_path
  end

  private

  def render_image
    card = solid_image(WIDTH, HEIGHT, WOOL)

    if number
      numeral = colorize(display_text("Nº #{number}", 40), GOLD)
      card = card.composite(numeral, :over, x: [ MARGIN ], y: [ 72 ])
    end

    byline_y = HEIGHT - band.height - 76
    card = card.composite(colorize(title_text(byline_y - TITLE_Y - 24), ON_WOOL), :over, x: [ MARGIN ], y: [ TITLE_Y ])

    byline = colorize(Vips::Image.text("Henrique Cardoso de Faria · hencf.org", font: "sans 26", rgba: true), ON_WOOL_SOFT)
    card = card.composite(byline, :over, x: [ MARGIN ], y: [ byline_y ])

    card.composite(band, :over, x: [ 0 ], y: [ HEIGHT - band.height ])
  end

  # The title at the largest size that stops short of the byline.
  def title_text(max_height)
    markup = escape_markup(@post.title)
    TITLE_SIZES.each do |size|
      text = display_text(markup, size, width: WIDTH - 2 * MARGIN)
      return text if text.height <= max_height || size == TITLE_SIZES.last
    end
  end

  def number
    return @number if defined?(@number)

    @number = @post.number
  end

  def display_text(markup, size, width: nil)
    options = { font: "Gloock #{size}", fontfile: DISPLAY_FONT, rgba: true, spacing: (size * 0.08).round }
    options[:width] = width if width
    Vips::Image.text(markup, **options)
  end

  # The running head, one 48x40 repeat tiled across the card's foot.
  def band
    @band ||= begin
      tile = Vips::Image.new_from_file(BAND)
      tile.replicate((WIDTH / tile.width) + 1, 1).crop(0, 0, WIDTH, tile.height)
    end
  end

  def solid_image(width, height, hex_color)
    Vips::Image.black(width, height).new_from_image(hex_to_rgb(hex_color) + [ 255 ]).copy(interpretation: :srgb)
  end

  def colorize(text_image, hex_color)
    alpha = text_image.extract_band(3)
    alpha.new_from_image(hex_to_rgb(hex_color)).copy(interpretation: :srgb).bandjoin(alpha)
  end

  def hex_to_rgb(hex)
    hex = hex.delete("#")
    [ hex[0..1], hex[2..3], hex[4..5] ].map { |c| c.to_i(16) }
  end

  def escape_markup(text)
    text.gsub("&", "&amp;").gsub("<", "&lt;").gsub(">", "&gt;")
  end

  def cleanup_stale_images
    # The digest is always 8 characters, so "ruby" never matches "ruby-4"'s cards.
    Dir[OUTPUT_DIR.join("#{@post.slug}-#{"?" * 8}.png")].each { |f| File.delete(f) }
  end

  def digest
    Digest::MD5.hexdigest("#{STYLE}:#{number}:#{@post.title}")[0, 8]
  end

  def filename
    "#{@post.slug}-#{digest}.png"
  end

  def output_path
    OUTPUT_DIR.join(filename)
  end

  def url_path
    "https://hencf.org/og/#{filename}"
  end
end
