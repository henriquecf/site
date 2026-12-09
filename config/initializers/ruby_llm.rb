RubyLLM.configure do |config|
  config.anthropic_api_key = ENV["ANTHROPIC_API_KEY"] || Rails.application.credentials.anthropic_api_key || "test-key"
  # The site's chat runs on Claude Haiku (ChatResponseJob::MODEL).
  config.default_model = "claude-haiku-5-5"
end
