require "test_helper"

class StructuredDataTest < ActionDispatch::IntegrationTest
  setup do
    @post = Post.create!(title: %(The "boring" backup), slug: "the-boring-backup", published_at: 1.day.ago,
      body: "Body text.", description: "It wasn't logged anywhere, & nobody noticed </script> in a description.")
  end

  test "a post's structured data parses, its title and description as written" do
    get post_path(slug: @post.slug)

    posting, breadcrumbs = json_ld.sole
    assert_equal @post.title, posting["headline"]
    assert_equal @post.description, posting["description"]
    assert_equal @post.title, breadcrumbs["itemListElement"].last["name"]
  end

  test "the blog's structured data parses, each post's title as written" do
    get blog_path

    blog = json_ld.sole
    assert_includes blog["blogPost"].map { |post| post["headline"] }, @post.title
  end

  test "a post without a description is described by its text as written" do
    post = Post.create!(title: "No description", slug: "no-description", published_at: 1.day.ago,
      body: %(It's a "quoted" & ampersanded body.))

    get post_path(slug: post.slug)

    assert_equal %(It's a "quoted" & ampersanded body.), json_ld.sole.first["description"]
  end

  private
    def json_ld
      css_select("script[type='application/ld+json']").map { |script| JSON.parse(script.text) }
    end
end
