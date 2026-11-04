require "test_helper"

# Drives ChatResponseJob against stubbed Groq streams, so it runs offline. The job
# rescues every error, so a broken RubyLLM call would otherwise fail silently.
class ChatResponseJobTest < ActiveJob::TestCase
  include ActionCable::TestHelper

  GROQ_URL = "https://api.groq.com/openai/v1/chat/completions"

  setup do
    @chat = Chat.new(session_id: "job-test")
    @chat.assume_model_exists = true
    @chat.provider = :openai
    @chat.save!
  end

  test "answers through a tool call without replaying reasoning to Groq" do
    requests = []
    responses = [
      stream(
        { role: "assistant", reasoning: "Let me search the blog." },
        { tool_calls: [ { index: 0, id: "call_1", type: "function",
                          function: { name: "search_blog_posts", arguments: { query: "AI" }.to_json } } ] },
        finish: "tool_calls"
      ),
      stream({ role: "assistant", reasoning: "Summarize." }, { content: "He writes about **AI**." }, finish: "stop")
    ]
    stub_request(:post, GROQ_URL).to_return(*responses.map { |response|
      ->(request) { requests << JSON.parse(request.body); response }
    })

    ChatResponseJob.perform_now(@chat.id, "What does Henrique write about AI?")

    assert_equal 2, requests.size
    assert_equal %w[developer user assistant tool], requests.last["messages"].map { |m| m["role"] }
    assert requests.last["messages"].none? { |m| m.key?("reasoning") || m.key?("reasoning_content") },
      "Groq rejects reasoning in conversation history"
    assert_equal "He writes about **AI**.", @chat.messages.where(role: "assistant").last.content
    assert_includes @chat.messages.find_by(role: "tool").content, "Building AI Features with Ruby on Rails"
    assert @chat.messages.all? { |m| m.thinking_text.nil? }
  end

  test "streams chunks into the assistant bubble, then replaces them with rendered Markdown" do
    stub_request(:post, GROQ_URL).to_return(
      stream({ role: "assistant" }, { content: "He writes about **AI**." }, finish: "stop")
    )

    broadcasts = capture_broadcasts("chat_#{@chat.id}") do
      ChatResponseJob.perform_now(@chat.id, "Hi")
    end

    answer = @chat.messages.where(role: "assistant").last
    target = "message_#{answer.id}_content"
    assert broadcasts.any? { |b| b.include?(%(action="append")) && b.include?(target) && b.include?("He writes about") },
      "streams the chunk into the bubble"
    assert broadcasts.any? { |b| b.include?(%(action="replace")) && b.include?(target) && b.include?("<strong>AI</strong>") },
      "replaces the raw text with rendered Markdown"
  end

  test "a second turn on the reloaded chat replays the history without reasoning" do
    requests = []
    responses = [
      stream({ role: "assistant", reasoning: "First." }, { content: "First answer." }, finish: "stop"),
      stream({ role: "assistant", reasoning: "Second." }, { content: "Second answer." }, finish: "stop")
    ]
    stub_request(:post, GROQ_URL).to_return(*responses.map { |response|
      ->(request) { requests << JSON.parse(request.body); response }
    })

    ChatResponseJob.perform_now(@chat.id, "First question")
    ChatResponseJob.perform_now(@chat.id, "Second question")

    assert_equal 2, requests.size
    assert_equal %w[developer user assistant user], requests.last["messages"].map { |m| m["role"] }
    assert requests.last["messages"].none? { |m| m.key?("reasoning") || m.key?("reasoning_content") },
      "Groq rejects reasoning in conversation history"
    assert_equal "Second answer.", @chat.messages.where(role: "assistant").last.content
  end

  test "reports a failed response to the error reporter instead of only logging it" do
    stub_request(:post, GROQ_URL).to_return(status: 500, body: { error: { message: "boom" } }.to_json,
      headers: { "Content-Type" => "application/json" })

    assert_error_reported(StandardError) do
      ChatResponseJob.perform_now(@chat.id, "Hi")
    end
  end

  private

  def stream(*deltas, finish:)
    chunks = deltas.map { |delta| { choices: [ { index: 0, delta: delta } ] } }
    chunks << { choices: [ { index: 0, delta: {}, finish_reason: finish } ],
                usage: { prompt_tokens: 10, completion_tokens: 5, total_tokens: 15 } }
    body = chunks.map { |chunk| "data: #{chunk.to_json}\n\n" }.join + "data: [DONE]\n\n"
    { status: 200, body: body, headers: { "Content-Type" => "text/event-stream" } }
  end
end
