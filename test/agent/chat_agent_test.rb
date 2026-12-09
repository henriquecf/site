require "test_helper"

# Recorded conversations with the real agent (Claude Haiku, the site's prompt and
# tools). Delete a cassette to record it again; that needs the Anthropic key.
class ChatAgentTest < ActiveSupport::TestCase
  setup do
    @chat = Chat.create!(session_id: "test-session", model: ChatResponseJob::MODEL, provider: :anthropic)
  end

  test "responds to a greeting about Henrique" do
    response = ask("agent/greeting", "Hi! What does Henrique do?")

    assert response.content.present?, "Expected a non-empty assistant response"
    assert_match(/engineer|software|rails/i, response.content)
  end

  test "knows about Henrique's skills" do
    response = ask("agent/skills", "What programming languages and frameworks does Henrique work with?")

    assert response.content.present?
    assert_match(/ruby|rails|elixir/i, response.content)
  end

  test "knows about BSPK work" do
    response = ask("agent/bspk", "Tell me about Henrique's work at BSPK")

    assert response.content.present?
    assert_match(/bspk|ai|luxury/i, response.content)
  end

  test "directs hiring inquiries to email" do
    response = ask("agent/hiring", "I want to hire Henrique for a Rails project. How do I get in touch?")

    assert response.content.present?
    assert_match(/elo\.henrique@gmail\.com/i, response.content)
  end

  test "answers questions about blog and writing" do
    response = ask("agent/blog_question", "Does Henrique write about technical topics?")

    assert response.content.present?
  end

  private

  def ask(cassette, question)
    VCR.use_cassette(cassette) { ChatResponseJob.configure(@chat).ask(question) }
    @chat.messages.where(role: "assistant").last
  end
end
