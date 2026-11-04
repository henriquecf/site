json.extract! post, :slug, :title, :status, :source, :published_at, :updated_at
json.url post_url(slug: post.slug)
json.preview_url post_preview_url(token: post.preview_token)
