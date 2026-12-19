module MetaTagsHelper
  SEARCH_DESCRIPTION_LENGTH = 160
  SHORTEST_SENTENCES_KEPT = 100

  # The page's one address: no tracking or other parameters (a link shared with ?utm_source= is the same page), but the
  # blog list's page number past the first, each page listing other posts.
  def canonical_page_url
    page = params[:page].to_s.to_i if request.path == blog_path
    "#{request.base_url}#{request.path}#{"?page=#{page}" if page.to_i > 1}"
  end

  # What a search result shows of a page: its description up to its last sentence that fits in 160 characters, or, when
  # that would leave too little, cut at a word. Shared links keep the whole description (og:description). The text is
  # read as plain text (content_for escaped a post's) and escaped once by the tag. An abbreviation's full stop ("e.g.")
  # passes for a sentence's end; the 100 characters kept make that rare enough.
  def search_description(text)
    text = CGI.unescapeHTML(text.to_s).squish
    return text if text.length <= SEARCH_DESCRIPTION_LENGTH

    # One character more than the limit: the space after a sentence ending right at it.
    sentences = text[0, SEARCH_DESCRIPTION_LENGTH + 1][/\A.*[.!?]["'”’)\]]*(?=\s)/]
    return sentences if sentences && sentences.length >= SHORTEST_SENTENCES_KEPT

    "#{text.truncate(SEARCH_DESCRIPTION_LENGTH - 1, omission: "", separator: " ").rstrip.sub(/[,;:]\z/, "")}…"
  end
end
