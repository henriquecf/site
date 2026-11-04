RubyLLM.configure do |config|
  config.openai_api_key = ENV["GROQ_API_KEY"] || Rails.application.credentials.groq_api_key || "test-key"
  config.openai_api_base = "https://api.groq.com/openai/v1"
  # Groq serves Chat Completions, not the Responses API that RubyLLM 2 defaults OpenAI to.
  # Set globally because a Chat record's protocol is not persisted across reloads.
  config.openai_protocol = :chat_completions
  config.default_model = "openai/gpt-oss-120b"
end
