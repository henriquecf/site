require "test_helper"

class ChatFlowTest < ActionDispatch::IntegrationTest
  test "GET /chat creates a session-scoped chat" do
    get chat_path
    assert_response :success
    assert_select "h1", "Chat with an AI assistant"
    assert_select ".chat-suggestion", count: 4
    assert session[:chat_session_id].present?
  end

  test "GET /chat returns same chat for same session" do
    get chat_path
    first_session_id = session[:chat_session_id]

    get chat_path
    assert_equal first_session_id, session[:chat_session_id]
    assert_equal 1, Chat.for_session(first_session_id).count
  end

  test "POST /chat/messages with empty content does not enqueue job" do
    get chat_path

    assert_no_enqueued_jobs do
      post chat_messages_path, params: { content: "" }
    end
  end

  test "POST /chat/messages enqueues ChatResponseJob" do
    get chat_path

    assert_enqueued_with(job: ChatResponseJob) do
      post chat_messages_path, params: { content: "Hello" }, as: :turbo_stream
    end
  end

  test "a new chat runs on Claude Haiku" do
    get chat_path

    chat = Chat.for_session(session[:chat_session_id]).last
    assert_equal [ "claude-haiku-5-5", "anthropic" ], [ chat.model.model_id, chat.provider ]
  end

  test "past the hourly limit, the visitor is told why nothing happens" do
    get chat_path
    # The test cache is a null store, so make the controller's counter (not Rack::Attack's) report a 21st message.
    store = MessagesController.cache_store
    store.define_singleton_method(:increment) { |key, *| key.to_s.start_with?("rate-limit") ? 21 : 1 }
    begin
      assert_no_enqueued_jobs do
        post chat_messages_path, params: { content: "One more" }, as: :turbo_stream
      end
    ensure
      store.singleton_class.remove_method(:increment)
    end

    assert_response :too_many_requests
    assert_match "20 questions an hour", response.body
    assert_match %(turbo-stream action="append" target="messages"), response.body
  end

  test "Rack::Attack only backs up the hourly limit, so the controller's notice is what the visitor sees" do
    throttle = Rack::Attack.throttles.fetch("chat/messages")

    assert_operator throttle.limit, :>, MessagesController::HOURLY_LIMIT
  end

  test "chat page has nav with expected links" do
    get chat_path
    assert_select ".nav-links a[href='/blog']", "Blog"
    assert_select ".nav-links a[href='/resume']", "Resume"
  end
end
