module MessagesHelper
  # One line under a chat reply per tool the agent used, so the visitor sees what
  # it looked up before answering.
  def tool_call_label(tool_call)
    arguments = tool_call.arguments.to_h
    case tool_call.name
    when "search_blog_posts" then safe_join([ "Searched the blog for “", arguments["query"], "”" ])
    when "search_site_content" then safe_join([ "Searched the site for “", arguments["query"], "”" ])
    when "get_blog_post"
      post = Post.published.find_by(slug: arguments["slug"])
      post ? safe_join([ "Read ", link_to(post.title, post_path(slug: post.slug)) ]) : "Read a blog post"
    else "Looked something up"
    end
  end
end
