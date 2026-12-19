module StructuredDataHelper
  # JSON-LD written by to_json, never by hand in ERB: escape_javascript's \' isn't JSON, and a search engine drops the
  # whole block over one apostrophe. to_json also escapes <, > and &, so a text can't close the script.
  def json_ld_tag(data)
    tag.script(data.to_json.html_safe, type: "application/ld+json")
  end
end
