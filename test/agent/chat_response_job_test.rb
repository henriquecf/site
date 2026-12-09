require "test_helper"

# Drives ChatResponseJob against stubbed Anthropic streams, so it runs offline. The
# job rescues every error, so a broken RubyLLM call would otherwise fail silently.
class ChatResponseJobTest < ActiveJob::TestCase
  include ActionCable::TestHelper

  ANTHROPIC_URL = "https://api.anthropic.com/v1/messages"

  setup do
    @chat = Chat.create!(session_id: "job-test", model: ChatResponseJob::MODEL, provider: :anthropic)
  end

  test "asks Claude Haiku to think at low effort and show a summary of it" do
    requests = []
    stub_request(:post, ANTHROPIC_URL).to_return(->(request) {
      requests << JSON.parse(request.body)
      stream(text("Hello."), stop: "end_turn")
    })

    ChatResponseJob.perform_now(@chat.id, "Hi")

    assert_equal "claude-haiku-5-5", requests.last["model"]
    assert_equal({ "type" => "adaptive", "display" => "summarized" }, requests.last["thinking"].slice("type", "display"))
    assert_equal "low", requests.last.dig("output_config", "effort")
  end

  test "answers through a tool call and replays the signed thinking to Claude" do
    requests = []
    responses = [
      stream(thinking("Let me search the blog.", signature: "sig-1"),
             tool_use("toolu_1", "search_blog_posts", { query: "AI" }), stop: "tool_use"),
      stream(text("He writes about **AI**."), stop: "end_turn")
    ]
    stub_request(:post, ANTHROPIC_URL).to_return(*responses.map { |response|
      ->(request) { requests << JSON.parse(request.body); response }
    })

    ChatResponseJob.perform_now(@chat.id, "What does Henrique write about AI?")

    assert_equal 2, requests.size
    replayed = requests.last["messages"].find { |m| m["role"] == "assistant" }["content"]
    assert_includes replayed, { "type" => "thinking", "thinking" => "Let me search the blog.", "signature" => "sig-1" },
      "Claude rejects a tool-use turn whose thinking was dropped"
    assert_equal "He writes about **AI**.", @chat.messages.where(role: "assistant").last.content
    assert_equal "Let me search the blog.", @chat.messages.where(role: "assistant").first.thinking_text
    assert_includes @chat.messages.find_by(role: "tool").content, "Building AI Features with Ruby on Rails"
  end

  test "streams the reasoning and the answer into the reply, then renders the Markdown" do
    stub_request(:post, ANTHROPIC_URL).to_return(
      stream(thinking("Checking the knowledge base.", signature: "sig"), text("He writes about **AI**."), stop: "end_turn")
    )

    broadcasts = capture_broadcasts("chat_#{@chat.id}") do
      ChatResponseJob.perform_now(@chat.id, "Hi")
    end

    answer = @chat.messages.where(role: "assistant").last
    assert broadcasts.any? { |b| b.include?(%(action="append")) && b.include?("message_#{answer.id}_thinking_text") && b.include?("Checking the knowledge base.") },
      "streams the reasoning summary"
    assert broadcasts.any? { |b| b.include?(%(action="append")) && b.include?("message_#{answer.id}_content") && b.include?("He writes about") },
      "streams the answer"
    assert broadcasts.any? { |b| b.include?(%(action="replace")) && b.include?("message_#{answer.id}_content") && b.include?("<strong>AI</strong>") },
      "replaces the raw text with rendered Markdown"
  end

  test "moves a chat started on Groq onto Claude Haiku" do
    groq_chat = Chat.new(session_id: "groq-era", model: "openai/gpt-oss-120b")
    groq_chat.assume_model_exists = true
    groq_chat.provider = :openai
    groq_chat.save!
    groq_chat.messages.create!(role: "user", content: "Earlier question")
    groq_chat.messages.create!(role: "assistant", content: "Earlier answer from Groq.")
    stub_request(:post, ANTHROPIC_URL).to_return(stream(text("Hello."), stop: "end_turn"))

    assert_equal "openai/gpt-oss-120b", groq_chat.model.model_id

    ChatResponseJob.perform_now(groq_chat.id, "Hi")

    assert_equal [ "claude-haiku-5-5", "anthropic" ], [ groq_chat.reload.model.model_id, groq_chat.provider ]
    assert_equal "Hello.", groq_chat.messages.where(role: "assistant").last.content
  end

  test "reports a failed response and tells the visitor" do
    stub_request(:post, ANTHROPIC_URL).to_return(status: 500, body: { type: "error", error: { type: "api_error", message: "boom" } }.to_json,
      headers: { "Content-Type" => "application/json" })

    broadcasts = nil
    assert_error_reported(StandardError) do
      broadcasts = capture_broadcasts("chat_#{@chat.id}") { ChatResponseJob.perform_now(@chat.id, "Hi") }
    end
    assert broadcasts.any? { |b| b.include?("chat-error") && b.include?("Try asking again") }
  end

  test "drops the job quietly when the visitor cleared the chat before it ran" do
    @chat.destroy!

    assert_nothing_raised { ChatResponseJob.perform_now(@chat.id, "Hi") }
  end

  private

  def thinking(text, signature:)
    [ { type: "content_block_start", content_block: { type: "thinking", thinking: "" } },
      { type: "content_block_delta", delta: { type: "thinking_delta", thinking: text } },
      { type: "content_block_delta", delta: { type: "signature_delta", signature: signature } } ]
  end

  def text(text)
    [ { type: "content_block_start", content_block: { type: "text", text: "" } },
      { type: "content_block_delta", delta: { type: "text_delta", text: text } } ]
  end

  def tool_use(id, name, input)
    [ { type: "content_block_start", content_block: { type: "tool_use", id: id, name: name, input: {} } },
      { type: "content_block_delta", delta: { type: "input_json_delta", partial_json: input.to_json } } ]
  end

  # One server-sent-events body in Anthropic's streaming shape.
  def stream(*blocks, stop:)
    events = [ { type: "message_start", message: { id: "msg_1", type: "message", role: "assistant", model: "claude-haiku-5-5",
                                                   content: [], stop_reason: nil, usage: { input_tokens: 10, output_tokens: 1 } } } ]
    blocks.each_with_index do |block, index|
      block.each { |event| events << event.merge(index: index) }
      events << { type: "content_block_stop", index: index }
    end
    events << { type: "message_delta", delta: { stop_reason: stop }, usage: { output_tokens: 5 } }
    events << { type: "message_stop" }
    body = events.map { |event| "event: #{event[:type]}\ndata: #{event.to_json}\n\n" }.join
    { status: 200, body: body, headers: { "Content-Type" => "text/event-stream" } }
  end
end
