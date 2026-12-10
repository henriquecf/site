require "test_helper"

class ApplicationHelperTest < ActionView::TestCase
  test "a title steps down a size as it grows, at 35 and 59 characters" do
    assert_equal "title-short", title_length_class("I Blamed the Ruby Upgrade")
    assert_equal "title-short", title_length_class("a" * 34)
    assert_equal "title-medium", title_length_class("a" * 35)
    assert_equal "title-medium", title_length_class("a" * 58)
    assert_equal "title-long", title_length_class("a" * 59)
  end

  test "a missing title counts as short" do
    assert_equal "title-short", title_length_class(nil)
  end
end
