require "test_helper"

class PostTest < ActiveSupport::TestCase
  test "status is draft without published_at" do
    assert_equal "draft", Post.new(published_at: nil).status
  end

  test "status is scheduled when published_at is in the future" do
    assert_equal "scheduled", Post.new(published_at: 1.day.from_now).status
  end

  test "status is published when published_at has passed" do
    assert_equal "published", Post.new(published_at: 1.minute.ago).status
  end

  test "source defaults to file" do
    assert_equal "file", Post.new.source
  end

  test "source must be file or api" do
    post = posts(:unpublished_post)
    post.source = "email"

    assert_not post.valid?
    assert_includes post.errors[:source], "is not included in the list"
  end

  test "slug must be URL- and filename-safe" do
    post = posts(:unpublished_post)

    [ "../../etc/passwd", "Has Spaces", "UPPER", "trailing-", "a/b" ].each do |slug|
      post.slug = slug
      assert_not post.valid?, "expected #{slug.inspect} to be rejected"
      assert_includes post.errors[:slug], "is invalid"
    end

    [ "draft-post", "rails-8", "snake_case" ].each do |slug|
      post.slug = slug
      assert post.valid?, "expected #{slug.inspect} to be accepted"
    end
  end

  test "preview_token finds the post with the preview purpose only" do
    post = posts(:unpublished_post)
    token = post.preview_token

    assert_equal post, Post.find_signed(token, purpose: :preview)
    assert_nil Post.find_signed(token)
  end

  test "preview_token expires after 30 days" do
    post = posts(:unpublished_post)
    token = post.preview_token

    travel 31.days do
      assert_nil Post.find_signed(token, purpose: :preview)
    end
  end
  test "number counts published posts in publication order" do
    first = posts(:rails_ai_post)
    second = Post.create!(title: "Second", body: "Body.", published_at: first.published_at + 1.day)

    assert_equal 1, first.number
    assert_equal 2, second.number
    assert_nil posts(:unpublished_post).number
  end

  test "sections lists the body's second-level headings with their anchors" do
    post = Post.new(title: "T", body: "Intro.\n\n## First part\n\nText.\n\n### Detail\n\n## Second part\n\nMore.")

    assert_equal [ [ "first-part", "First part" ], [ "second-part", "Second part" ] ], post.sections
    assert_includes post.body_html, %(<h2 id="first-part">)
  end
  test "older and newer link published posts in publication order" do
    middle = posts(:rails_ai_post)
    older = Post.create!(title: "Older", body: "Body.", published_at: middle.published_at - 1.day)
    newer = Post.create!(title: "Newer", body: "Body.", published_at: middle.published_at + 1.day)
    Post.create!(title: "Scheduled", body: "Body.", published_at: 1.year.from_now)

    assert_equal older, middle.older
    assert_equal newer, middle.newer
    assert_nil older.older
    assert_nil newer.newer
  end

  test "posts published at the same moment are ordered by id" do
    first = posts(:rails_ai_post)
    twin = Post.create!(title: "Twin", body: "Body.", published_at: first.published_at)

    assert_equal [ 1, 2 ], [ first.number, twin.number ]
    assert_equal twin, first.newer
    assert_equal first, twin.older
    assert_nil first.older
    assert_nil twin.newer
  end

  test "numbered lists carry each post's number from one query" do
    first = posts(:rails_ai_post)
    second = Post.create!(title: "Second", body: "Body.", published_at: first.published_at + 1.day)

    queries = 0
    counter = ->(*, payload) { queries += 1 unless payload[:name] == "SCHEMA" }
    listed = ActiveSupport::Notifications.subscribed(counter, "sql.active_record") do
      Post.numbered.map { |post| [ post, post.number ] }
    end

    assert_equal [ [ second, 2 ], [ first, 1 ] ], listed
    assert_equal 1, queries
    assert_equal [ [ second, 2 ] ], Post.numbered.search("Second").map { |post| [ post, post.number ] }
  end
end
