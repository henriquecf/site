class ChatResponseJob < ApplicationJob
  TOOLS = [ SearchBlogPostsTool, GetBlogPostTool, SearchSiteContentTool ].freeze

  def perform(chat_id, content)
    chat = Chat.find(chat_id)
    # Not persisted by RubyLLM 2, and Groq's model isn't in its registry
    chat.assume_model_exists = true

    chat
      .with_instructions(AgentContext.system_prompt)
      .with_tools(*TOOLS)
      .after_message { |msg| msg.instance_variable_set(:@thinking, nil) if msg&.thinking }
      .ask(content) do |chunk|
        if chunk.content.present?
          chat.messages.where(role: "assistant").last
            &.broadcast_append_chunk(chunk.content)
        end
      end

    chat.messages.where(role: "assistant").last
      &.broadcast_rendered_content
  rescue => e
    # The visitor only sees a reply that never arrives, so this is the one
    # place a broken Groq call or RubyLLM change shows up: report it.
    Rails.error.report(e, handled: true, context: { chat_id: chat_id })
    Rails.logger.error("ChatResponseJob failed: #{e.message}")
  end
end
