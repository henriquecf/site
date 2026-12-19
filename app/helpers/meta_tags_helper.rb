module MetaTagsHelper
  SEARCH_DESCRIPTION_LENGTH = 160
  SHORTEST_SENTENCES_KEPT = 100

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
