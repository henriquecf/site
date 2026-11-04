# Bearer token for the publishing API (/api/v1). With no token configured,
# the API answers 404 to everything.
Rails.application.config.x.posts_api_token =
  ENV["POSTS_API_TOKEN"].presence || Rails.application.credentials.posts_api_token
