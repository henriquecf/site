# Geometry for the Viana gold on the velvet masthead (shared/_pendant): the
# chain, the festoon of beads and the filigree heart. Everything is fine wire and
# granules in currentColor, which the stylesheet sets to --gold. None of it
# depends on the page, so each piece is worked out once per process.
module OrnamentHelper
  VIEW_W = 560
  VIEW_H = 462
  CENTRE_X = VIEW_W / 2

  # The heart in its own coordinates: lobes near y = -90, tip at y = 142.
  HEART = "M0,-58 C-18,-112 -122,-112 -122,-28 C-122,42 -42,92 0,142 " \
          "C42,92 122,42 122,-28 C122,-112 18,-112 0,-58 Z".freeze
  HEART_AT = [ CENTRE_X, 276 ].freeze
  HEART_SCALE = 1.08

  # Font size and baseline for what the heart holds: a post's number, or the
  # "hf" monogram when there is none.
  def pendant_numeral(numeral)
    numeral = numeral.to_s.presence || "hf"
    monogram = !numeral.match?(/\A\d+\z/)
    size = monogram ? 92 : { 1 => 104, 2 => 96 }.fetch(numeral.length, 74)
    baseline = HEART_AT[1] + (monogram ? 28 : 40)
    { text: numeral, monogram: monogram, size: size, x: CENTRE_X, y: baseline }
  end

  class << self
    # A long string of hollow beads hung from the top edge either side of the
    # heart, dipping just below its tip.
    def festoon_points
      @festoon_points ||= begin
        half = bezier_points([ 14, -8 ], [ 30, 318 ], [ 150, 456 ], [ CENTRE_X, 452 ], spacing: 1)
        format_points(space_evenly(half + half.reverse.drop(1).map { |x, y| [ VIEW_W - x, y ] }, 14.6))
      end
    end

    # Two strands of chain from above the top edge to the bail. They start
    # well above it so that, as the pendant swings, the masthead always clips
    # their ends and no loose link shows. Links alternate
    # face-on (an oval) and edge-on (a bar), so each strand is two polylines
    # that carry a marker at every point: [[points, "link" | "bar"], ...].
    def chain_strands
      @chain_strands ||= begin
        bail_top = HEART_AT[1] - 160 * HEART_SCALE
        strand = bezier_points([ 80, -42 ], [ 150, 96 ], [ 214, bail_top - 2 ], [ CENTRE_X - 3, bail_top + 2 ], spacing: 9.4)
        [ strand, strand.map { |x, y| [ VIEW_W - x, y ] } ].flat_map do |points|
          faces, edges = points.partition.with_index { |_, i| i.even? }
          [ [ format_points(faces), "link" ], [ format_points(edges), "bar" ] ]
        end
      end
    end

    def heart_transform
      "translate(#{HEART_AT.join(",")}) scale(#{HEART_SCALE})"
    end

    # Scrolls of wire inside the frame, mirrored either side.
    def scroll_paths
      @scroll_paths ||= begin
        left = [
          scroll(-60, -46, 21, turns: 1.6, start: 0.6),
          scroll(-84, 6, 13, turns: 1.4, start: -1.2),
          scroll(-56, 58, 11, turns: 1.3, start: -2.2),
          scroll(-24, 94, 7, turns: 1.2, start: -2.6)
        ]
        left + left.map { |d| mirror_path(d) }
      end
    end

    # Granules where the wires would be soldered.
    def granules
      @granules ||= begin
        left = [ [ -30, -72 ], [ -96, -50 ], [ -98, 34 ], [ -40, 84 ] ]
        left + left.map { |x, y| [ -x, y ] } + [ [ 0, 120 ] ]
      end
    end

    # The flame that rises from the heart's notch: three leaves of wire, each
    # with a vein. [[outline, vein], ...]
    def flame_leaves
      @flame_leaves ||= [ [ 0, -60, 70, 17 ], [ -21, -62, 42, 11 ], [ 21, -62, 42, 11 ] ].map do |cx, base, height, width|
        top = base - height
        outline = "M#{cx},#{base} C#{cx - width},#{base - height * 0.4} #{cx - width * 0.5},#{base - height * 0.78} #{cx},#{top} " \
                  "C#{cx + width * 0.5},#{base - height * 0.78} #{cx + width},#{base - height * 0.4} #{cx},#{base} Z"
        vein = "M#{cx},#{base - 4} C#{cx - width * 0.45},#{base - height * 0.4} #{cx - width * 0.2},#{base - height * 0.62} #{cx},#{base - height * 0.82}"
        [ outline, vein ]
      end
    end

    private

    # An Archimedean spiral, from its eye outwards.
    def scroll(cx, cy, radius, turns:, start:)
      steps = (turns * 40).ceil
      points = (0..steps).map do |i|
        t = i.to_f / steps
        angle = start + t * turns * 2 * Math::PI
        r = radius * (0.14 + 0.86 * t)
        [ cx + r * Math.cos(angle), cy + r * Math.sin(angle) ]
      end
      "M" + format_points(points).tr(" ", "L")
    end

    def mirror_path(d)
      d.gsub(/(-?\d+(?:\.\d+)?),/) { "#{format_number(-Regexp.last_match(1).to_f)}," }
    end

    # Points along a cubic Bézier, evenly spaced along its length.
    def bezier_points(p0, p1, p2, p3, spacing:)
      dense = (0..600).map do |i|
        t = i / 600.0
        mt = 1 - t
        [ 0, 1 ].map { |k| mt**3 * p0[k] + 3 * mt**2 * t * p1[k] + 3 * mt * t**2 * p2[k] + t**3 * p3[k] }
      end
      space_evenly(dense, spacing)
    end

    def space_evenly(dense, spacing)
      points = [ dense.first ]
      travelled = 0.0
      dense.each_cons(2) do |a, b|
        travelled += Math.hypot(b[0] - a[0], b[1] - a[1])
        if travelled >= spacing
          points << b
          travelled = 0.0
        end
      end
      points
    end

    def format_points(points)
      points.map { |x, y| "#{format_number(x)},#{format_number(y)}" }.join(" ")
    end

    def format_number(n)
      rounded = n.round(1)
      rounded == rounded.to_i ? rounded.to_i.to_s : rounded.to_s
    end
  end
end
