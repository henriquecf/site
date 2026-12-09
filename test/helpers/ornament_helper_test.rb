require "test_helper"

class OrnamentHelperTest < ActionView::TestCase
  test "a post number is set in the heart, smaller as it grows" do
    one, two, three = [ 7, 32, 104 ].map { |n| pendant_numeral(n) }

    assert_equal "32", two[:text]
    refute two[:monogram]
    assert_operator one[:size], :>, two[:size]
    assert_operator two[:size], :>, three[:size]
  end

  test "with no number the heart holds the hf monogram" do
    assert_equal({ text: "hf", monogram: true }, pendant_numeral(nil).slice(:text, :monogram))
  end

  test "the festoon hangs symmetrically about the heart, on a four-strand chain" do
    xs = OrnamentHelper.festoon_points.split.map { |point| point.split(",").first.to_f }

    assert_in_delta OrnamentHelper::VIEW_W, xs.first + xs.last, 2
    assert_equal 4, OrnamentHelper.chain_strands.size
  end

  test "the pendant renders as decoration" do
    render partial: "shared/pendant", locals: { numeral: 12 }

    assert_select "svg.pendant[aria-hidden=true][focusable=false]"
    assert_select "svg.pendant text", "12"
  end
end
