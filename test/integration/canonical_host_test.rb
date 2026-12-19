require "test_helper"

class CanonicalHostTest < ActionDispatch::IntegrationTest
  test "www answers with a permanent redirect to the same address on the bare domain" do
    host! "www.hencf.org"

    get "/blog/some-post?utm_source=linkedin"

    assert_response :moved_permanently
    assert_redirected_to "https://hencf.org/blog/some-post?utm_source=linkedin"
  end

  test "a page's canonical leaves out tracking parameters, but keeps the blog's page number" do
    post = posts(:rails_ai_post)

    get post_path(slug: post.slug, utm_source: "linkedin")
    assert_equal "http://www.example.com/blog/#{post.slug}", css_select("link[rel=canonical]").sole["href"]
    assert_equal "http://www.example.com/blog/#{post.slug}", css_select("meta[property='og:url']").sole["content"]

    get blog_path(page: 2, utm_source: "x")
    assert_equal "http://www.example.com/blog?page=2", css_select("link[rel=canonical]").sole["href"]
  end

  test "www keeps a POST a POST, so a form or the API isn't turned into a GET" do
    host! "www.hencf.org"

    post "/api/v1/posts"

    assert_response :permanent_redirect
    assert_redirected_to "https://hencf.org/api/v1/posts"
  end

  test "a page number is kept only on the blog's list, and a malformed one breaks nothing" do
    get "/resume", params: { page: 2 }
    assert_equal "http://www.example.com/resume", css_select("link[rel=canonical]").sole["href"]

    get "/resume?page[a]=1"
    assert_response :success

    get "/blog?page[]=2"
    assert_response :success
    assert_equal "http://www.example.com/blog", css_select("link[rel=canonical]").sole["href"]
  end
end
