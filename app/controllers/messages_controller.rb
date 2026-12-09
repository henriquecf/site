class MessagesController < ApplicationController
  HOURLY_LIMIT = 20

  rate_limit to: HOURLY_LIMIT, within: 1.hour, by: -> { session[:chat_session_id] }, with: -> { rate_limited }

  def create
    @chat = Chat.for_session(session_id).order(created_at: :desc).first!

    if content.present?
      ChatResponseJob.perform_later(@chat.id, content)
    end

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to chat_path }
    end
  end

  private

  # Without this the visitor sends a question and nothing ever comes back.
  def rate_limited
    render turbo_stream: turbo_stream.append("messages", partial: "messages/rate_limited"), status: :too_many_requests
  end

  def session_id
    session[:chat_session_id]
  end

  def content
    params[:content]
  end
end
