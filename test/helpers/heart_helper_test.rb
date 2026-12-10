require "test_helper"

class HeartHelperTest < ActionView::TestCase
  test "a post number is the label on the chip pad, and three digits still fit" do
    two, three = [ 32, 104 ].map { |n| heart_label(n) }

    assert_equal "32", two[:text]
    refute two[:monogram]
    assert_operator two[:size], :>=, three[:size]
    assert_operator three[:width], :<, HeartHelper::CHIP[:width] - 16
  end

  test "with no number the pad carries hf" do
    assert_equal({ text: "hf", monogram: true }, heart_label(nil).slice(:text, :monogram))
  end

  test "the maze is seeded, so every page and every process draws the same board" do
    first = HeartHelper.board
    HeartHelper.instance_variable_set(:@board, nil)

    assert_equal first, HeartHelper.board
  end

  test "no trace loops back to its start, so no two caps sit on one spot" do
    board = HeartHelper.board

    board[:traces].each { |trace| assert_not_equal trace[:points].first, trace[:points].last }
    spots = board[:caps].map { |cap| [ cap[:x], cap[:y] ] }
    assert_equal spots.size, spots.uniq.size
  end

  test "every trace runs on the grid with chamfered corners and stays inside the outline" do
    board = HeartHelper.board

    assert_operator board[:traces].size, :>, 40
    board[:traces].each do |trace|
      trace[:points].each_cons(2) do |(x1, y1), (x2, y2)|
        dx, dy = (x2 - x1).abs, (y2 - y1).abs
        assert dx < 0.01 || dy < 0.01 || (dx - dy).abs < 0.01, "segment not orthogonal or at 45 degrees: #{trace[:d]}"
      end
      next if trace[:pulse]

      trace[:points].each do |point|
        assert HeartHelper.inside?(point, inset: 8), "#{point.inspect} sits on or beyond the outline"
      end
    end
  end

  test "the board carries vias, dots, pads and code glyphs" do
    board = HeartHelper.board

    assert_equal %w[dot pad via], board[:caps].map { |cap| cap[:kind] }.uniq.sort
    assert_operator board[:glyphs].size, :>=, 4
  end

  test "the pulse runs from the edge connector into the chip pad" do
    pulse = HeartHelper.board[:traces].find { |trace| trace[:pulse] }
    start, finish = pulse[:points].first, pulse[:points].last

    assert_in_delta HeartHelper.edge_x(start[1]), start[0], 1
    assert_equal HeartHelper::CHIP[:x] + HeartHelper::CHIP[:width], finish[0]
  end

  test "the heart renders as decoration" do
    render partial: "shared/heart", locals: { numeral: 12 }

    assert_select "svg.heart-board[aria-hidden=true][focusable=false]"
    assert_select "svg.heart-board text.heart-label", "12"
    assert_select "svg.heart-board path.heart-pulse"
  end
end
