require "test_helper"

class PostCachingTest < ActionDispatch::IntegrationTest
  setup do
    # A fixed OG image keeps the page from rendering one with libvips.
    @post = posts(:rails_ai_post).tap { |post| post.update!(og_image_url: "https://hencf.org/og/fixture.png") }
  end

  test "a cached post page goes stale when a newer post is published" do
    get post_path(slug: @post.slug)
    assert_response :success
    etag = response.headers["ETag"]

    newer = Post.create!(title: "Newer", body: "Body.", published_at: 1.hour.from_now, og_image_url: "https://hencf.org/og/fixture.png")
    travel 2.hours do
      get post_path(slug: @post.slug), headers: { "If-None-Match" => etag }
      assert_response :success
      assert_select "a[rel=next][href=?]", post_path(slug: newer.slug)
    end
  end
end
