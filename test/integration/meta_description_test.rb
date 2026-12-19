require "test_helper"

class MetaDescriptionTest < ActionDispatch::IntegrationTest
  test "a long description is cut for search after its last sentence that fits, and shared whole" do
    first = "SQLite's write-ahead log grew to 124 GB on a server with 160 GB of disk, and nothing in the app said so."
    description = "#{first} This is how I found it, what kept it growing, and the one setting that stopped it."
    post = Post.create!(title: "The WAL file", slug: "the-wal-file", body: "Body.", published_at: 1.day.ago, description:)

    get post_path(slug: post.slug)

    assert_operator description.length, :>, 160
    assert_equal first, meta("name='description'")
    assert_equal description, meta("property='og:description'")
  end

  test "a long description without a sentence end to stop at is cut at a word" do
    description = "A tour of " + ([ "the tools, the hooks and the checks" ] * 8).join(", ") + "."
    post = Post.create!(title: "Tools", slug: "tools-tour", body: "Body.", published_at: 1.day.ago, description:)

    get post_path(slug: post.slug)

    cut = meta("name='description'")
    assert_operator cut.length, :<=, 160
    assert cut.end_with?("…"), cut
    assert description.start_with?(cut.delete_suffix("…").rstrip), cut
  end

  test "a sentence ending right at the limit, or inside a quote, is kept whole" do
    at_limit = "#{"word " * 31}ends." # 160 characters
    post = Post.create!(title: "Limit", slug: "at-the-limit", body: "Body.", published_at: 1.day.ago, description: "#{at_limit} More after it.")
    get post_path(slug: post.slug)
    assert_equal 160, at_limit.length
    assert_equal at_limit, meta("name='description'")

    quoted = %(#{"word " * 22}and then it said "it works.")
    post.update!(description: "#{quoted} More after it, long enough to pass the limit of a search result.")
    get post_path(slug: post.slug)
    assert_equal quoted, meta("name='description'")
  end

  private
    def meta(selector) = css_select("meta[#{selector}]").sole["content"]
end
