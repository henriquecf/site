class Message < ApplicationRecord
  # broadcasts_to below owns the Turbo stream; RubyLLM 2.2 could broadcast too.
  acts_as_message broadcasts: false

  broadcasts_to ->(message) { "chat_#{message.chat_id}" }

  # RubyLLM 2 picks a partial per role (messages/assistant, messages/tool_calls, ...).
  # The single messages/_message partial handles every role, for page renders and
  # broadcasts_to alike, so keep pointing at it.
  def to_partial_path
    "messages/message"
  end

  # A reply that failed never arrives, so tell the visitor in the conversation.
  def self.broadcast_error(chat_id)
    Turbo::StreamsChannel.broadcast_append_to "chat_#{chat_id}",
      target: "messages",
      partial: "messages/error"
  end

  def broadcast_append_chunk(content)
    broadcast_append_to "chat_#{chat_id}",
      target: "message_#{id}_content",
      partial: "messages/content",
      locals: { content: content }
  end

  def broadcast_append_thinking(text)
    broadcast_append_to "chat_#{chat_id}",
      target: "message_#{id}_thinking_text",
      partial: "messages/content",
      locals: { content: text }
  end

  def broadcast_rendered_content
    reload
    broadcast_replace_to "chat_#{chat_id}",
      target: "message_#{id}_content",
      partial: "messages/rendered_content",
      locals: { message: self }
  end
end
