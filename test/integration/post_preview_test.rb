require "test_helper"

class PostPreviewTest < ActionDispatch::IntegrationTest
  setup do
    @draft = posts(:unpublished_post)
    # A fixed OG image keeps the published page from rendering one with libvips.
    @published = posts(:rails_ai_post).tap { |post| post.update!(og_image_url: "https://hencf.org/og/fixture.png") }
  end

  test "renders a draft with the post template and noindex" do
    get post_preview_path(token: @draft.preview_token)

    assert_response :success
    assert_select "h1.post-title", "Draft Post"
    assert_select ".post-body", /a draft post that is not published yet/
    assert_select ".post-date", "Draft"
    assert_select "meta[name=robots][content='noindex, nofollow']"
  end

  test "renders a scheduled post with its publish date" do
    @draft.update!(published_at: Time.utc(2030, 5, 1, 9))

    get post_preview_path(token: @draft.preview_token)

    assert_response :success
    assert_select ".post-date", "Scheduled for May 1, 2030"
    assert_select "meta[name=robots][content='noindex, nofollow']"
  end

  test "redirects to the public page once the post is published" do
    get post_preview_path(token: @published.preview_token)

    assert_redirected_to post_path(slug: @published.slug)
  end

  test "is not tracked by Ahoy" do
    get post_path(slug: @published.slug), headers: BROWSER_HEADERS
    assert_response :success
    assert_equal 1, Ahoy::Event.count, "the published page should be tracked, or this test proves nothing"

    assert_no_difference -> { Ahoy::Event.count } do
      get post_preview_path(token: @draft.preview_token), headers: BROWSER_HEADERS
    end
    assert_response :success
  end

  test "404s for a tampered token" do
    get post_preview_path(token: "#{@draft.preview_token}x")

    assert_response :not_found
  end

  test "404s for a signed id made for another purpose" do
    get post_preview_path(token: @draft.signed_id)

    assert_response :not_found
  end

  test "404s once the token has expired" do
    token = @draft.preview_token

    travel 31.days do
      get post_preview_path(token: token)
    end

    assert_response :not_found
  end

  test "the published page is not noindex" do
    get post_path(slug: @published.slug)

    assert_response :success
    assert_select "meta[name=robots]", count: 0
  end

  test "drafts stay out of the blog index and feed" do
    get blog_path
    assert_no_match @draft.slug, response.body

    get blog_feed_path
    assert_no_match @draft.slug, response.body
  end
end
