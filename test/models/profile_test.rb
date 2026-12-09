require "test_helper"

class ProfileTest < ActiveSupport::TestCase
  RECORD_LISTS = %w[profile.experience profile.projects profile.community profile.education profile.languages].freeze

  # A list item like "- AI integration: agentic systems" is a one-key hash in
  # YAML, and the resume would print it as {"AI integration": "..."}. Quote it.
  test "every list item outside the record lists is plain text" do
    text_lists(Profile.data).each do |path, items|
      items.each_with_index do |item, i|
        assert_kind_of String, item, "#{path}[#{i}] parsed as #{item.class}: #{item.inspect}"
      end
    end
  end

  private

  def text_lists(node, path = "profile")
    case node
    when Hash
      node.flat_map { |key, child| text_lists(child, "#{path}.#{key}") }
    when Array
      if RECORD_LISTS.include?(path)
        node.each_with_index.flat_map { |child, i| text_lists(child, "#{path}[#{i}]") }
      else
        [ [ path, node ] ]
      end
    else
      []
    end
  end
end
