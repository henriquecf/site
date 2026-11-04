json.partial! "api/v1/posts/post", post: @post
json.extract! @post, :description, :body, :content_modified_at, :linkedin_body, :x_body, :og_image_url, :created_at
