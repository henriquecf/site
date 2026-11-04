# Publishing API. Inherits from ActionController::API rather than
# ApplicationController so allow_browser doesn't turn away scripts and agents,
# and Ahoy doesn't count API calls as page views.
class Api::V1::BaseController < ActionController::API
  include ActionController::HttpAuthentication::Token::ControllerMethods

  before_action :authenticate

  rescue_from ActiveRecord::RecordNotFound do
    render json: { error: "Not found" }, status: :not_found
  end

  private

  def authenticate
    expected = Rails.configuration.x.posts_api_token
    return head :not_found if expected.blank?

    authenticated = authenticate_with_http_token do |token, _options|
      ActiveSupport::SecurityUtils.secure_compare(token, expected)
    end

    render json: { error: "Unauthorized" }, status: :unauthorized unless authenticated
  end

  def render_errors(record)
    render json: { errors: record.errors.full_messages }, status: :unprocessable_content
  end
end
