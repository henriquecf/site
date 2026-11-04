require "test_helper"

class PostFilesTest < ActiveSupport::TestCase
  SITE = "https://hencf.example".freeze
  TOKEN = "pull-token".freeze

  setup do
    @dir = Pathname(Dir.mktmpdir)
    @out = StringIO.new
    @files = PostFiles.new(@dir, out: @out)
  end

  teardown do
    FileUtils.rm_rf(@dir)
  end

  # load

  test "load creates posts from yml + md pairs" do
    write_pair "hello-files", { "title" => "Hello files", "published_at" => Time.utc(2026, 1, 1) }, "Body"

    @files.load

    post = Post.find_by!(slug: "hello-files")
    assert_equal "Hello files", post.title
    assert_equal "Body", post.body
    assert_equal Time.utc(2026, 1, 1), post.published_at
    assert_equal "file", post.source
    assert_includes @out.string, "Created hello-files"
  end

  test "load updates changed posts and skips unchanged ones" do
    write_pair "draft-post", { "title" => "Draft Post" }, "This is a draft post that is not published yet."
    write_pair "building-ai-features-rails", { "title" => "Retitled", "published_at" => Time.utc(2026, 2, 1, 12) }, "New body"

    @files.load

    assert_includes @out.string, "Skipping draft-post (unchanged)"
    assert_includes @out.string, "Updated building-ai-features-rails"
    assert_equal "Retitled", posts(:rails_ai_post).reload.title
  end

  test "load skips a yml without its md" do
    @dir.join("orphan.yml").write({ "title" => "Orphan" }.to_yaml)

    @files.load

    assert_includes @out.string, "Skipping orphan (missing orphan.md)"
    assert_not Post.exists?(slug: "orphan")
  end

  test "load never overwrites a post the API owns" do
    posts(:unpublished_post).update!(source: "api", title: "Edited through the API")
    write_pair "draft-post", { "title" => "Stale title from the file" }, "Stale body"

    @files.load

    assert_equal "Edited through the API", posts(:unpublished_post).reload.title
    assert_includes @out.string, "Skipping draft-post (managed by the API)"
  end

  test "load recreates pulled API posts with source api" do
    write_pair "from-backup", { "title" => "From backup", "source" => "api" }, "Body"

    @files.load

    assert_equal "api", Post.find_by!(slug: "from-backup").source
  end

  # pull

  test "pull writes the posts the API owns, and load restores them" do
    stub_list [ summary("api-post", "api"), summary("draft-post", "file") ]
    stub_show "api-post",
      "title" => "API post", "description" => "Desc", "body" => "# Hi\n\n![pixel](https://hencf.example/rails/active_storage/blobs/proxy/abc/pixel.png)\n",
      "published_at" => "2026-11-01T09:30:00.000Z", "content_modified_at" => nil,
      "linkedin_body" => "LinkedIn\n\nTwo paragraphs", "x_body" => "Tweet", "og_image_url" => nil

    @files.pull(site_url: SITE, token: TOKEN)

    assert_equal(
      { "title" => "API post", "published_at" => Time.utc(2026, 11, 1, 9, 30), "description" => "Desc",
        "linkedin_body" => "LinkedIn\n\nTwo paragraphs", "x_body" => "Tweet", "source" => "api" },
      YAML.safe_load_file(@dir.join("api-post.yml"), permitted_classes: [ Time ])
    )
    assert_equal "# Hi\n\n![pixel](https://hencf.example/rails/active_storage/blobs/proxy/abc/pixel.png)\n", @dir.join("api-post.md").read
    assert_not @dir.join("draft-post.yml").exist?, "file posts are already in git; pull leaves them alone"
    assert_includes @out.string, "Pulled api-post"

    @files.load

    restored = Post.find_by!(slug: "api-post")
    assert_equal "API post", restored.title
    assert_equal "api", restored.source
    assert_equal Time.utc(2026, 11, 1, 9, 30), restored.published_at
    assert_equal "LinkedIn\n\nTwo paragraphs", restored.linkedin_body
  end

  test "pull never deletes files, even of API posts it didn't fetch" do
    # Pulling from the wrong SITE_URL must not wipe the backup.
    write_pair "old-slug", { "title" => "Not on that site", "source" => "api" }, "Body"
    stub_list []

    @files.pull(site_url: SITE, token: TOKEN)

    assert @dir.join("old-slug.yml").exist?
    assert @dir.join("old-slug.md").exist?
  end

  test "pull fails loudly when the API refuses" do
    stub_request(:get, "#{SITE}/api/v1/posts").to_return(status: 401, body: { error: "Unauthorized" }.to_json)

    error = assert_raises(RuntimeError) { @files.pull(site_url: SITE, token: TOKEN) }
    assert_match "401", error.message
  end

  test "pull refuses a slug that isn't filename-safe" do
    stub_list [ summary("../escape", "api") ]

    assert_raises(RuntimeError) { @files.pull(site_url: SITE, token: TOKEN) }
    assert_empty Dir.children(@dir)
  end

  private

  def write_pair(slug, data, body)
    @dir.join("#{slug}.yml").write(data.to_yaml)
    @dir.join("#{slug}.md").write(body)
  end

  def summary(slug, source)
    { "slug" => slug, "title" => slug.titleize, "status" => "published", "source" => source }
  end

  def stub_list(posts)
    stub_request(:get, "#{SITE}/api/v1/posts")
      .with(headers: { "Authorization" => "Bearer #{TOKEN}" })
      .to_return(status: 200, body: posts.to_json, headers: { "Content-Type" => "application/json" })
  end

  def stub_show(slug, fields)
    stub_request(:get, "#{SITE}/api/v1/posts/#{slug}")
      .with(headers: { "Authorization" => "Bearer #{TOKEN}" })
      .to_return(status: 200, body: fields.merge("slug" => slug, "source" => "api").to_json,
        headers: { "Content-Type" => "application/json" })
  end
end
