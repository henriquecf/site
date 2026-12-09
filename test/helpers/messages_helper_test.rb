require "test_helper"

class MessagesHelperTest < ActionView::TestCase
  ToolCall = Struct.new(:name, :arguments)

  test "says what each tool looked up, in the visitor's terms" do
    post = posts(:rails_ai_post)

    assert_equal "Searched the blog for “evals”", tool_call_label(ToolCall.new("search_blog_posts", { "query" => "evals" }))
    assert_equal "Searched the site for “Kamal”", tool_call_label(ToolCall.new("search_site_content", { "query" => "Kamal" }))
    assert_dom_equal %(Read <a href="/blog/#{post.slug}">#{post.title}</a>),
      tool_call_label(ToolCall.new("get_blog_post", { "slug" => post.slug }))
  end

  test "falls back to plain words for an unknown post or tool" do
    assert_equal "Read a blog post", tool_call_label(ToolCall.new("get_blog_post", { "slug" => "no-such-post" }))
    assert_equal "Looked something up", tool_call_label(ToolCall.new("something_new", {}))
  end

  test "escapes what the model passed" do
    assert_equal "Searched the blog for “&lt;b&gt;”", tool_call_label(ToolCall.new("search_blog_posts", { "query" => "<b>" }))
  end
end
