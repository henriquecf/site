class ChatResponseJob < ApplicationJob
  MODEL = "claude-haiku-5-5"
  TOOLS = [ SearchBlogPostsTool, GetBlogPostTool, SearchSiteContentTool ].freeze

  # "New chat" deletes the session's chats, maybe before a queued reply runs.
  discard_on ActiveRecord::RecordNotFound

  # The site's agent: Claude Haiku with the site's prompt and tools. The recorded
  # agent tests configure their chats through here too.
  def self.configure(chat)
    # with_model also moves a chat started on an earlier model onto this one.
    chat
      .with_model(MODEL, provider: :anthropic)
      .with_instructions(AgentContext.system_prompt)
      .with_tools(*TOOLS)
      # Low effort answers as well as medium on this site's questions, in about half
      # the time; the summary is the reasoning the visitor sees above the answer.
      .with_thinking(effort: :low, display: :summarized)
  end

  def perform(chat_id, content)
    chat = Chat.find(chat_id)
    return unless answer(chat, content)

    chat.messages.where(role: "assistant").last&.broadcast_rendered_content
  end

  private

  def answer(chat, content)
    self.class.configure(chat)
      .ask(content) do |chunk|
        message = chunk.message
        message.broadcast_append_thinking(chunk.thinking.text) if chunk.thinking&.text.present?
        message.broadcast_append_chunk(chunk.content) if chunk.content.present?
      end
  rescue => e
    # The visitor would only see a reply that never arrives, so say so, and report it:
    # this is the one place a broken API call or RubyLLM change shows up.
    Rails.error.report(e, handled: true, context: { chat_id: chat.id })
    Rails.logger.error("ChatResponseJob failed: #{e.message}")
    Message.broadcast_error(chat.id)
    false
  end
end
