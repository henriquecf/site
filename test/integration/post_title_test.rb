require "test_helper"

class PostTitleTest < ActionDispatch::IntegrationTest
  test "a post's title is its own, without the author's name after it" do
    post = posts(:rails_ai_post)

    get post_path(slug: post.slug)

    assert_equal post.title, css_select("title").sole.text
    assert_equal post.title, css_select("meta[property='og:title']").sole["content"]
  end
end
