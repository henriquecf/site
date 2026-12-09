ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
require "rails/test_help"
require "vcr"
require "webmock/minitest"

VCR.configure do |config|
  config.cassette_library_dir = "test/cassettes"
  config.hook_into :webmock
  config.filter_sensitive_data("<ANTHROPIC_API_KEY>") { ENV["ANTHROPIC_API_KEY"] || Rails.application.credentials.anthropic_api_key }
  # The account's organization and workspace ids have no place in a public repo.
  config.before_record do |interaction|
    interaction.response.headers.delete("Anthropic-Organization-Id")
    interaction.response.headers.delete("Anthropic-Workspace-Id")
  end
  config.default_cassette_options = { record: :once, match_requests_on: [ :method, :uri, :body ] }
  config.allow_http_connections_when_no_cassette = false
end

module ActiveSupport
  class TestCase
    # Run tests in parallel with specified workers
    parallelize(workers: :number_of_processors)

    # Setup all fixtures in test/fixtures/*.yml for all tests in alphabetical order.
    fixtures :all

    # Add more helper methods to be used by all tests here...
  end
end

class ActionDispatch::IntegrationTest
  # A modern desktop Chrome: allow_browser lets it in, and Ahoy doesn't take it for a bot.
  BROWSER_HEADERS = { "User-Agent" => "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 " \
                                      "(KHTML, like Gecko) Chrome/130.0.0.0 Safari/537.36" }.freeze
end

# Configures a known publishing API token for the duration of each test.
module PostsApiTestHelper
  TOKEN = "test-posts-api-token".freeze

  def self.included(base)
    base.setup do
      @posts_api_token_was = Rails.configuration.x.posts_api_token
      Rails.configuration.x.posts_api_token = TOKEN
    end

    base.teardown do
      Rails.configuration.x.posts_api_token = @posts_api_token_was
    end
  end

  def api_headers(token = TOKEN)
    { "Authorization" => "Bearer #{token}" }
  end
end
