class Message < ApplicationRecord
  # broadcasts_to below owns the Turbo stream; RubyLLM 2.2 could broadcast too.
  acts_as_message broadcasts: false

  broadcasts_to ->(message) { "chat_#{message.chat_id}" }

  # Groq does not support reasoning_content in conversation history,
  # so strip thinking fields to avoid errors on subsequent turns.
  after_save :clear_thinking_fields, if: -> { thinking_text.present? || thinking_signature.present? }

  # RubyLLM 2 picks a partial per role (messages/assistant, messages/tool_calls, ...).
  # The single messages/_message partial handles every role, for page renders and
  # broadcasts_to alike, so keep pointing at it.
  def to_partial_path
    "messages/message"
  end

  def broadcast_append_chunk(content)
    broadcast_append_to "chat_#{chat_id}",
      target: "message_#{id}_content",
      partial: "messages/content",
      locals: { content: content }
  end

  def broadcast_rendered_content
    reload
    broadcast_replace_to "chat_#{chat_id}",
      target: "message_#{id}_content",
      partial: "messages/rendered_content",
      locals: { message: self }
  end

  private

  def clear_thinking_fields
    update_columns(thinking_text: nil, thinking_signature: nil)
  end
end
