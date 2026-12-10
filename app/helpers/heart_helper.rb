# The circuit heart in the velvet masthead (shared/_heart): a faceted heart
# outline in gold, routed inside with a maze of fine traces, vias, pads and a
# few code glyphs, around a chip pad that carries the post's number. One trace
# runs from an edge connector on the right facet into the chip: the once-a-visit
# pulse travels along it.
#
# The maze comes from a seeded random walk on a 10-unit grid, so every page and
# every process draws the same board. It's worked out once per process.
module HeartHelper
  VIEW_W = 400
  VIEW_H = 440
  SEED = 2025

  OUTLINE = [
    [ 200, 110 ], [ 232, 72 ], [ 285, 52 ], [ 338, 66 ], [ 372, 108 ], [ 380, 165 ], [ 360, 228 ],
    [ 318, 292 ], [ 262, 352 ], [ 200, 412 ], [ 138, 352 ], [ 82, 292 ], [ 40, 228 ], [ 20, 165 ],
    [ 28, 108 ], [ 62, 66 ], [ 115, 52 ], [ 168, 72 ]
  ].freeze

  # The chip in the middle, its pins (three a side) and the edge connector the
  # pulse enters by.
  CHIP = { x: 138, y: 182, width: 124, height: 52 }.freeze
  PIN_ROWS = [ 198, 208, 218 ].freeze
  PIN_LENGTH = 8
  CONNECTOR_Y = 188

  STEP = 10
  CHAMFER = 3.6
  INSET = 14

  # Code glyphs, drawn from the top-left node they occupy, with their
  # footprint in grid steps [columns, rows].
  GLYPHS = {
    "brace-open" => [ [ 2, 4 ], ->(x, y) { "M#{x + 10},#{y} H#{x + 6.2} Q#{x + 3},#{y} #{x + 3},#{y + 4} V#{y + 11} Q#{x + 3},#{y + 15} #{x},#{y + 15} Q#{x + 3},#{y + 15} #{x + 3},#{y + 19} V#{y + 26} Q#{x + 3},#{y + 30} #{x + 6.2},#{y + 30} H#{x + 10}" } ],
    "brace-close" => [ [ 2, 4 ], ->(x, y) { "M#{x},#{y} H#{x + 3.8} Q#{x + 7},#{y} #{x + 7},#{y + 4} V#{y + 11} Q#{x + 7},#{y + 15} #{x + 10},#{y + 15} Q#{x + 7},#{y + 15} #{x + 7},#{y + 19} V#{y + 26} Q#{x + 7},#{y + 30} #{x + 3.8},#{y + 30} H#{x}" } ],
    "bracket-open" => [ [ 2, 4 ], ->(x, y) { "M#{x + 9},#{y} H#{x + 1.5} V#{y + 30} H#{x + 9}" } ],
    "bracket-close" => [ [ 2, 4 ], ->(x, y) { "M#{x + 1},#{y} H#{x + 8.5} V#{y + 30} H#{x + 1}" } ],
    "chevron-left" => [ [ 2, 3 ], ->(x, y) { "M#{x + 10},#{y} L#{x},#{y + 10} L#{x + 10},#{y + 20}" } ],
    "chevron-right" => [ [ 2, 3 ], ->(x, y) { "M#{x},#{y} L#{x + 10},#{y + 10} L#{x},#{y + 20}" } ]
  }.freeze

  # What the chip pad says: a post's number, or "hf" where there is none.
  def heart_label(numeral)
    text = numeral.to_s.presence || "hf"
    monogram = !text.match?(/\A\d+\z/)
    size = text.length > 2 ? 27 : 31
    tracking = monogram ? 0.06 : 0.14
    # Tabular figures in Hanken Grotesk run about 0.6em; "hf" a little less.
    width = text.length * size * (monogram ? 0.55 : 0.6) + (text.length - 1) * size * tracking
    {
      text: text, monogram: monogram, size: size, tracking: tracking, width: width.round(1),
      # Letter-spacing trails the last glyph, so nudge right by half of it.
      x: VIEW_W / 2 + (size * tracking / 2).round(1),
      y: CHIP[:y] + CHIP[:height] / 2 + 1
    }
  end

  class << self
    # { traces: [{d:, points:, fine:, pulse:}], caps: [{kind:, x:, y:}],
    #   glyphs: [{kind:, d:}], pins: [d, ...] }
    def board
      @board ||= Maze.new(Random.new(SEED)).draw
    end

    def outline_points
      OUTLINE.map { |x, y| "#{x},#{y}" }.join(" ")
    end

    def inside?(point, inset: 0)
      x, y = point
      crossings = OUTLINE.each_with_index.count do |(x1, y1), i|
        x2, y2 = OUTLINE[(i + 1) % OUTLINE.size]
        (y1 > y) != (y2 > y) && x < x1 + (y - y1) * (x2 - x1).fdiv(y2 - y1)
      end
      crossings.odd? && edge_distance(point) >= inset
    end

    # Where the right-hand facets cross a given height.
    def edge_x(y)
      OUTLINE.each_with_index.filter_map do |(x1, y1), i|
        x2, y2 = OUTLINE[(i + 1) % OUTLINE.size]
        next unless (y1 <= y && y <= y2) || (y2 <= y && y <= y1)
        next if y1 == y2

        x1 + (y - y1) * (x2 - x1).fdiv(y2 - y1)
      end.max
    end

    def format_number(n)
      rounded = n.round(1)
      rounded == rounded.to_i ? rounded.to_i.to_s : rounded.to_s
    end

    private

    def edge_distance((x, y))
      OUTLINE.each_with_index.map do |(x1, y1), i|
        x2, y2 = OUTLINE[(i + 1) % OUTLINE.size]
        dx, dy = x2 - x1, y2 - y1
        t = (((x - x1) * dx + (y - y1) * dy).fdiv(dx * dx + dy * dy)).clamp(0, 1)
        Math.hypot(x - (x1 + t * dx), y - (y1 + t * dy))
      end.min
    end
  end

  # The random walk. Nodes sit at x = 10k and y = 10k + 8, which puts the chip's
  # pins and the connector trace on the grid.
  class Maze
    DIRECTIONS = [ [ 1, 0 ], [ 0, 1 ], [ -1, 0 ], [ 0, -1 ] ].freeze

    def initialize(rng)
      @rng = rng
      @taken = {}
      @traces = []
      @caps = []
      @glyphs = []
    end

    def draw
      reserve_chip
      route_pulse
      place_glyphs
      route_pins
      route_free_traces
      scatter_dots
      { traces: @traces, caps: @caps, glyphs: @glyphs, pins: pins }
    end

    private

    def nodes
      @nodes ||= (0..HeartHelper::VIEW_W).step(HeartHelper::STEP).flat_map do |x|
        (8..HeartHelper::VIEW_H).step(HeartHelper::STEP).map { |y| [ x, y ] }
      end.select { |node| HeartHelper.inside?(node, inset: HeartHelper::INSET) }
    end

    def node_set
      @node_set ||= nodes.to_h { |node| [ node, true ] }
    end

    def free?(node)
      node_set[node] && !@taken[node]
    end

    def chip
      HeartHelper::CHIP
    end

    # The chip and a step of clearance around it; its pins stay open as starts.
    def reserve_chip
      nodes.each do |x, y|
        next unless x.between?(chip[:x] - 8, chip[:x] + chip[:width] + 8) && y.between?(chip[:y] - 4, chip[:y] + chip[:height] + 4)

        @taken[[ x, y ]] = true
      end
    end

    def pins
      left, right = chip[:x], chip[:x] + chip[:width]
      HeartHelper::PIN_ROWS.flat_map do |y|
        [ "M#{left - HeartHelper::PIN_LENGTH},#{y} H#{left}", "M#{right},#{y} H#{right + HeartHelper::PIN_LENGTH}" ]
      end
    end

    # In from the edge connector: along the connector row, down a jog to the
    # middle pin row, into the chip's right side.
    def route_pulse
      right = chip[:x] + chip[:width]
      y = HeartHelper::CONNECTOR_Y
      mid = HeartHelper::PIN_ROWS[1]
      edge = HeartHelper.edge_x(y).round(1)
      points = [ [ edge, y ], [ 310, y ], [ 310, mid ], [ right, mid ] ]
      [ [ 270, mid ], [ 280, mid ], [ 290, mid ], [ 300, mid ], [ 310, mid ], [ 310, 198 ] ].each { |node| @taken[node] = true }
      (310..360).step(10) { |x| @taken[[ x, y ]] = true }
      (300..370).step(10) { |x| @taken[[ x, y - 10 ]] = true; @taken[[ x, y + 10 ]] = true if x > 310 }
      @traces << trace(points, pulse: true)
    end

    def place_glyphs
      kinds = HeartHelper::GLYPHS.keys
      placed = 0
      nodes.shuffle(random: @rng).each do |x, y|
        break if placed >= 8

        kind = kinds[placed % kinds.size]
        (cols, rows), shape = HeartHelper::GLYPHS[kind]
        footprint = (-1..cols).to_a.product((-1..rows).to_a).map { |i, j| [ x + i * 10, y + j * 10 ] }
        next unless footprint.all? { |node| free?(node) }

        footprint.each { |node| @taken[node] = true }
        top = kind.start_with?("chevron") ? y + 5 : y
        @glyphs << { kind: kind, d: shape.call(x, top) }
        placed += 1
      end
    end

    # A trace leaves every pin but the pulse's, heading away from the chip.
    def route_pins
      HeartHelper::PIN_ROWS.each do |y|
        [ [ chip[:x] - HeartHelper::PIN_LENGTH, -1 ], [ chip[:x] + chip[:width] + HeartHelper::PIN_LENGTH, 1 ] ].each do |x, dx|
          next if dx == 1 && y == HeartHelper::PIN_ROWS[1]

          @taken[[ x, y ]] = true
          walk([ x, y ], [ dx, 0 ], min: 3, max: 9, start_cap: false)
        end
      end
    end

    def route_free_traces
      nodes.shuffle(random: @rng).each do |node|
        next unless free?(node)

        walk(node, DIRECTIONS.sample(random: @rng), min: 2, max: 11)
      end
    end

    # Grow a trace from start, mostly straight, turning now and then; keep it
    # if it got at least `min` nodes long.
    def walk(start, direction, min:, max:, start_cap: true)
      path = [ start ]
      # Taken from the first step, so the walk can't circle back onto its start.
      was_taken = @taken[start]
      @taken[start] = true
      target = @rng.rand(min..max)
      run = 0
      while path.size < target
        if run >= 2 && @rng.rand < 0.32
          turned = turn(direction)
          direction = turned if free?(step(path.last, turned))
        end
        nxt = step(path.last, direction)
        unless free?(nxt)
          turned = turn(direction)
          break unless free?(step(path.last, turned))

          direction = turned
          run = 0
          nxt = step(path.last, direction)
        end
        path << nxt
        @taken[nxt] = true
        run += 1
      end

      if path.size < [ min, 2 ].max
        path.drop(1).each { |node| @taken.delete(node) }
        @taken.delete(start) unless was_taken
        return
      end

      fine = path.size < 5
      @traces << trace(corners(path), fine: fine)
      cap(path.first, path[1], fine) if start_cap
      cap(path.last, path[-2], fine)
    end

    # The end of a trace: a via ring, a solder dot or a small pad along it.
    def cap(node, from, fine)
      roll = @rng.rand
      kind = roll < 0.5 ? "via" : roll < 0.82 ? "dot" : "pad"
      @caps << { kind: kind, x: node[0], y: node[1], wide: node[1] == from[1], fine: fine }
    end

    def scatter_dots
      nodes.each do |node|
        next unless free?(node) && @rng.rand < 0.18

        @taken[node] = true
        @caps << { kind: "dot", x: node[0], y: node[1], lone: true, fine: true }
      end
    end

    def step((x, y), (dx, dy))
      [ x + dx * HeartHelper::STEP, y + dy * HeartHelper::STEP ]
    end

    def turn((dx, dy))
      @rng.rand < 0.5 ? [ -dy, dx ] : [ dy, -dx ]
    end

    # Only the nodes where the trace changes direction, plus its ends.
    def corners(path)
      [ path.first ] + path.each_cons(3).filter_map do |a, b, c|
        b unless (b[0] - a[0]) * (c[1] - b[1]) == (b[1] - a[1]) * (c[0] - b[0])
      end + [ path.last ]
    end

    # A polyline with each corner cut at 45 degrees.
    def trace(points, fine: false, pulse: false)
      cut = [ points.first ]
      points.each_cons(3) do |a, b, c|
        cut << toward(b, a, HeartHelper::CHAMFER)
        cut << toward(b, c, HeartHelper::CHAMFER)
      end
      cut << points.last
      d = "M" + cut.map { |x, y| "#{HeartHelper.format_number(x)},#{HeartHelper.format_number(y)}" }.join(" L")
      { d: d, points: cut.map { |x, y| [ x.round(1), y.round(1) ] }, fine: fine, pulse: pulse }
    end

    def toward(from, to, distance)
      length = Math.hypot(to[0] - from[0], to[1] - from[1])
      [ from[0] + (to[0] - from[0]) * distance / length, from[1] + (to[1] - from[1]) * distance / length ]
    end
  end
end
