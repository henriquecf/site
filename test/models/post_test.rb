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
end
