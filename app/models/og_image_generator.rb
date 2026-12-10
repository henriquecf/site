require "vips"

class OgImageGenerator
  WIDTH = 1200
  HEIGHT = 630
  OUTPUT_DIR = Rails.root.join("public/og")

  # Bump when the card's look changes: social sites cache a card by its URL.
  STYLE = "circuito-1"

  # The site's own world: black velvet, the circuit heart with the post's
  # number on its chip, the title in white, the twisted gold cord along the foot.
  VELVET = "#141010"
  ON_VELVET = "#FFFFFF"
  GOLD_PALE = "#E8CF8A"
  TEXT_X = 560
  TEXT_RIGHT = 80
  TITLE_TOP = 64
  TITLE_SIZES = [ 64, 54, 46, 40, 34 ].freeze

  # Bodoni Moda as static TTF instances (at small optical sizes, so the
  # hairlines survive a card shown as a thumbnail): fontconfig on the
  # server reads them, where it can't read the variable woff2 the site serves.
  # OFL, see lib/og_image/BodoniModa-OFL.txt.
  TITLE_FONT = Rails.root.join("lib/og_image/BodoniModa-DisplayItalic.ttf").to_s
  # Hanken Grotesk (OFL, lib/og_image/HankenGrotesk-OFL.txt): semibold, cut to
  # the digits and "hf", for the label on the heart's chip, as on the site.
  LABEL_FONT = Rails.root.join("lib/og_image/HankenGrotesk-Label.ttf").to_s
  # Literata (OFL, lib/og_image/Literata-OFL.txt): semibold at optical size
  # 12, cut to Latin-1, for the byline.
  BYLINE_FONT = Rails.root.join("lib/og_image/Literata-Byline.ttf").to_s
  # Pre-rendered from shared/_heart and app/assets/images/cord.svg: Active
  # Storage blocks libvips' untrusted loaders, the SVG one among them.
  HEART = Rails.root.join("lib/og_image/heart.png").to_s
  CORD = Rails.root.join("lib/og_image/cord-tile.png").to_s
  # The heart is drawn 440px wide (HeartHelper's 400-unit board at 1.1); this
  # is where it sits on the card, and where its chip's middle lands.
  HEART_AT = [ 60, 36 ].freeze
  HEART_SCALE = 1.1
  CHIP_CENTRE = [
    HEART_AT[0] + (HeartHelper::CHIP[:x] + HeartHelper::CHIP[:width] / 2.0) * HEART_SCALE,
    HEART_AT[1] + (HeartHelper::CHIP[:y] + HeartHelper::CHIP[:height] / 2.0) * HEART_SCALE
  ].map(&:round).freeze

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
    card = solid_image(WIDTH, HEIGHT, VELVET)
    card = card.composite(heart, :over, x: [ HEART_AT[0] ], y: [ HEART_AT[1] ])

    # The number is the chip's label, tracked like the site's.
    text = number&.to_s || "hf"
    size = text.length > 2 ? 30 : 34
    label = colorize(text_image(%(<span letter_spacing="#{(size * 0.14 * 1024).round}">#{text}</span>), LABEL_FONT, "Hanken Label SemiBold", size), GOLD_PALE)
    card = card.composite(label, :over, x: [ CHIP_CENTRE[0] - label.width / 2 + (size * 0.07).round ], y: [ CHIP_CENTRE[1] - label.height / 2 ])

    # The title sits in the middle of the space above the byline.
    byline_y = HEIGHT - cord.height - 92
    room = title_room
    title = title_text(room)
    card = card.composite(colorize(title, ON_VELVET), :over, x: [ TEXT_X ], y: [ TITLE_TOP + [ (room - title.height) / 2, 0 ].max ])

    # Tracked Literata capitals, like the site's datelines.
    byline = colorize(text_image(%(<span letter_spacing="3072">HENRIQUE CARDOSO DE FARIA · HENCF.ORG</span>), BYLINE_FONT, "Literata Byline", 17), GOLD_PALE)
    card = card.composite(byline, :over, x: [ TEXT_X ], y: [ byline_y ])

    card.composite(cord, :over, x: [ 0 ], y: [ HEIGHT - cord.height - 22 ])
  end

  # The height the title may take, from TITLE_TOP to clear of the byline.
  def title_room
    HEIGHT - cord.height - 92 - TITLE_TOP - 40
  end

  # The title at the largest size that stops short of the byline. One too long
  # even at the smallest size loses words from the end, behind an ellipsis.
  def title_text(max_height)
    TITLE_SIZES.each do |size|
      text = title_image(@post.title, size)
      return text if text.height <= max_height
    end

    words = @post.title.split
    words.pop while words.size > 1 && title_image("#{words.join(" ")}…", TITLE_SIZES.last).height > max_height
    title_image("#{words.join(" ")}…", TITLE_SIZES.last)
  end

  def title_image(title, size)
    text_image(escape_markup(title), TITLE_FONT, "Bodoni Moda Display Italic", size, width: WIDTH - TEXT_X - TEXT_RIGHT, spacing: -(size * 0.18).round)
  end

  def number
    return @number if defined?(@number)

    @number = @post.number
  end

  def text_image(markup, fontfile, font, size, width: nil, spacing: nil)
    options = { font: "#{font} #{size}", fontfile: fontfile, rgba: true }
    options[:width] = width if width
    options[:spacing] = spacing if spacing
    Vips::Image.text(markup, **options)
  end

  def heart
    @heart ||= Vips::Image.new_from_file(HEART)
  end

  # The cord, one 56x24 repeat tiled across the card's foot.
  def cord
    @cord ||= begin
      tile = Vips::Image.new_from_file(CORD)
      tile.replicate((WIDTH / tile.width) + 1, 1).crop(0, 0, WIDTH, tile.height)
    end
  end

  def solid_image(width, height, hex_color)
    Vips::Image.black(width, height).new_from_image(hex_to_rgb(hex_color) + [ 255 ]).copy(interpretation: :srgb)
  end

  def colorize(text, hex_color)
    alpha = text.extract_band(3)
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
