module ApplicationHelper
  def render_markdown(text)
    return "" if text.blank?

    markdown = Redcarpet::Markdown.new(
      MarkdownRenderer.new(with_toc_data: true),
      fenced_code_blocks: true,
      autolink: true,
      tables: true,
      strikethrough: true
    )
    markdown.render(text).html_safe
  end

  # A post's title sets the masthead in display type; long titles step down a
  # size so the velvet doesn't run five lines deep.
  def title_length_class(title)
    case title.to_s.length
    when 0..34 then "title-short"
    when 35..58 then "title-medium"
    else "title-long"
    end
  end
end
