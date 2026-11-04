require "test_helper"

class PostsApiTest < ActionDispatch::IntegrationTest
  include PostsApiTestHelper

  # Authentication

  test "rejects requests without a token" do
    get api_v1_posts_path

    assert_response :unauthorized
    assert_equal({ "error" => "Unauthorized" }, response.parsed_body)
  end

  test "rejects requests with the wrong token" do
    get api_v1_posts_path, headers: api_headers("nope")

    assert_response :unauthorized
  end

  test "answers 404 to everything when no token is configured" do
    Rails.configuration.x.posts_api_token = nil

    get api_v1_posts_path, headers: api_headers("")
    assert_response :not_found

    post api_v1_posts_path, params: { title: "Hi", body: "Hi" }, headers: api_headers, as: :json
    assert_response :not_found
  end

  test "API requests are not tracked by Ahoy" do
    headers = api_headers.merge(BROWSER_HEADERS)

    assert_no_difference -> { Ahoy::Visit.count + Ahoy::Event.count } do
      get api_v1_posts_path, headers: headers
    end
    assert_response :success
  end

  # Reading

  test "lists every post, drafts included" do
    get api_v1_posts_path, headers: api_headers

    assert_response :success
    draft = response.parsed_body.find { |p| p["slug"] == "draft-post" }
    assert_equal "Draft Post", draft["title"]
    assert_equal "draft", draft["status"]
    assert_equal "file", draft["source"]
    assert_nil draft["published_at"]
    assert draft["updated_at"].present?
    assert_equal "http://www.example.com/blog/draft-post", draft["url"]
    assert_match %r{\Ahttp://www.example.com/blog/preview/.+}, draft["preview_url"]
    assert_nil draft["body"], "the list stays light; GET /api/v1/posts/:slug has the body"

    published = response.parsed_body.find { |p| p["slug"] == "building-ai-features-rails" }
    assert_equal "published", published["status"]
  end

  test "shows every field of a post" do
    get api_v1_post_path(slug: "building-ai-features-rails"), headers: api_headers

    assert_response :success
    body = response.parsed_body
    assert_equal "Building AI Features with Ruby on Rails", body["title"]
    assert_match "RubyLLM, Groq", body["body"]
    assert_match "A guide to building AI features", body["description"]
    assert_equal "2026-02-01T12:00:00.000Z", body["published_at"]
    %w[ slug status source content_modified_at linkedin_body x_body og_image_url created_at updated_at url preview_url ].each do |field|
      assert body.key?(field), "expected #{field} in the response"
    end
  end

  test "404s for an unknown slug" do
    get api_v1_post_path(slug: "nope"), headers: api_headers

    assert_response :not_found
    assert_equal({ "error" => "Not found" }, response.parsed_body)
  end

  # Creating

  test "creates a draft, deriving the slug from the title" do
    assert_difference -> { Post.count } do
      post api_v1_posts_path, params: { title: "Hello API World", body: "# Hi\n\nFrom curl." },
        headers: api_headers, as: :json
    end

    assert_response :created
    created = Post.find_by!(slug: "hello-api-world")
    assert_equal "api", created.source
    assert_nil created.published_at
    assert_equal "draft", response.parsed_body["status"]
    assert_equal "From curl.", Nokogiri::HTML(created.body_html).at("p").text
    assert_equal api_v1_post_url(slug: "hello-api-world"), response.location

    get response.parsed_body["preview_url"]
    assert_response :success
    assert_select "h1.post-title", "Hello API World"
  end

  test "creates a post with every field" do
    attributes = {
      title: "Everything", slug: "custom-slug", description: "Desc", body: "Body",
      published_at: "2026-01-02T03:04:05Z", content_modified_at: "2026-01-03T00:00:00Z",
      linkedin_body: "LinkedIn", x_body: "Tweet", og_image_url: "https://hencf.org/og/custom.png"
    }

    post api_v1_posts_path, params: attributes, headers: api_headers, as: :json

    assert_response :created
    created = Post.find_by!(slug: "custom-slug")
    assert_equal "Desc", created.description
    assert_equal Time.utc(2026, 1, 2, 3, 4, 5), created.published_at
    assert_equal Time.utc(2026, 1, 3), created.content_modified_at
    assert_equal "LinkedIn", created.linkedin_body
    assert_equal "Tweet", created.x_body
    assert_equal "https://hencf.org/og/custom.png", created.og_image_url
    assert_equal "published", response.parsed_body["status"]
  end

  test "accepts attributes nested under post" do
    post api_v1_posts_path, params: { post: { title: "Nested", body: "Body" } }, headers: api_headers, as: :json

    assert_response :created
    assert Post.exists?(slug: "nested")
  end

  test "ignores a source sent by the client" do
    post api_v1_posts_path, params: { title: "Sneaky", body: "Body", source: "file" }, headers: api_headers, as: :json

    assert_response :created
    assert_equal "api", Post.find_by!(slug: "sneaky").source
  end

  test "422s with error messages when the post is invalid" do
    assert_no_difference -> { Post.count } do
      post api_v1_posts_path, params: { description: "No title or body" }, headers: api_headers, as: :json
    end

    assert_response :unprocessable_content
    assert_includes response.parsed_body["errors"], "Title can't be blank"
    assert_includes response.parsed_body["errors"], "Body can't be blank"
  end

  test "422s when the slug is taken" do
    post api_v1_posts_path, params: { title: "Draft Post", body: "Again" }, headers: api_headers, as: :json

    assert_response :unprocessable_content
    assert_includes response.parsed_body["errors"], "Slug has already been taken"
  end

  # Updating

  test "updates only the fields sent, and takes the post over from the files" do
    draft = posts(:unpublished_post)

    patch api_v1_post_path(slug: draft.slug), params: { description: "Now with a description" },
      headers: api_headers, as: :json

    assert_response :success
    draft.reload
    assert_equal "Now with a description", draft.description
    assert_equal "Draft Post", draft.title
    assert_equal "This is a draft post that is not published yet.", draft.body
    assert_equal "api", draft.source
  end

  test "publishes and unpublishes through published_at" do
    draft = posts(:unpublished_post)

    patch api_v1_post_path(slug: draft.slug), params: { published_at: Time.current.iso8601 }, headers: api_headers, as: :json
    assert_equal "published", response.parsed_body["status"]
    assert draft.reload.published?

    patch api_v1_post_path(slug: draft.slug), params: { published_at: nil }, headers: api_headers, as: :json
    assert_equal "draft", response.parsed_body["status"]
    assert_nil draft.reload.published_at
  end

  test "refuses to change a post's slug" do
    # A file-backed post renamed here would come back under its old slug on
    # the next deploy, since posts:load would find no post with that slug.
    patch api_v1_post_path(slug: "draft-post"), params: { slug: "renamed" }, headers: api_headers, as: :json

    assert_response :unprocessable_content
    assert_includes response.parsed_body["errors"], "Slug can't be changed"
    assert Post.exists?(slug: "draft-post")
    assert_not Post.exists?(slug: "renamed")
  end

  test "accepts the post's own slug in an update" do
    patch api_v1_post_path(slug: "draft-post"), params: { slug: "draft-post", title: "Same slug" },
      headers: api_headers, as: :json

    assert_response :success
    assert_equal "Same slug", posts(:unpublished_post).reload.title
  end

  test "422s on a published_at it can't read, and leaves a live post live" do
    live = posts(:rails_ai_post)
    was = live.published_at

    %w[ now tomorrow 2026-13-45 ].each do |value|
      patch api_v1_post_path(slug: live.slug), params: { published_at: value }, headers: api_headers, as: :json

      assert_response :unprocessable_content
      assert_includes response.parsed_body["errors"], "Published at is not a valid time"
      assert_equal was, live.reload.published_at
    end
  end

  test "422s on a content_modified_at it can't read" do
    post api_v1_posts_path, params: { title: "Hi", body: "Hi", content_modified_at: "yesterday" },
      headers: api_headers, as: :json

    assert_response :unprocessable_content
    assert_includes response.parsed_body["errors"], "Content modified at is not a valid time"
  end

  test "422s when an update is invalid" do
    patch api_v1_post_path(slug: "draft-post"), params: { title: "" }, headers: api_headers, as: :json

    assert_response :unprocessable_content
    assert_includes response.parsed_body["errors"], "Title can't be blank"
    assert_equal "Draft Post", posts(:unpublished_post).reload.title
  end

  test "404s when updating an unknown slug" do
    patch api_v1_post_path(slug: "nope"), params: { title: "x" }, headers: api_headers, as: :json

    assert_response :not_found
  end

  # Sitemap

  test "refreshes the sitemap when a published post is created" do
    assert_enqueued_with(job: GenerateSitemapsJob) do
      post api_v1_posts_path, params: { title: "Live", body: "Body", published_at: 1.minute.ago.iso8601 },
        headers: api_headers, as: :json
    end
  end

  test "leaves the sitemap alone for drafts" do
    assert_no_enqueued_jobs(only: GenerateSitemapsJob) do
      post api_v1_posts_path, params: { title: "Quiet", body: "Body" }, headers: api_headers, as: :json
      patch api_v1_post_path(slug: "quiet"), params: { body: "Still a draft" }, headers: api_headers, as: :json
    end
  end

  test "refreshes the sitemap when a published post changes" do
    assert_enqueued_with(job: GenerateSitemapsJob) do
      patch api_v1_post_path(slug: "building-ai-features-rails"), params: { title: "New title" },
        headers: api_headers, as: :json
    end
  end

  test "refreshes the sitemap when a post is published or unpublished" do
    assert_enqueued_jobs 2, only: GenerateSitemapsJob do
      patch api_v1_post_path(slug: "draft-post"), params: { published_at: 1.minute.ago.iso8601 }, headers: api_headers, as: :json
      patch api_v1_post_path(slug: "draft-post"), params: { published_at: nil }, headers: api_headers, as: :json
    end
  end
end
