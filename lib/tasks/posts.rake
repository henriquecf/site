namespace :posts do
  desc "Load blog posts from db/posts/*.yml into the database (posts managed by the API are skipped)"
  task load: :environment do
    PostFiles.new.load
  end

  desc "Back up posts published through the API to db/posts/ (needs SITE_URL and POSTS_API_TOKEN)"
  task pull: :environment do
    site_url, token = ENV.values_at("SITE_URL", "POSTS_API_TOKEN")
    if site_url.blank? || token.blank?
      abort "Set SITE_URL and POSTS_API_TOKEN, e.g. SITE_URL=https://hencf.org POSTS_API_TOKEN=... bin/rails posts:pull"
    end

    PostFiles.new.pull(site_url: site_url, token: token)
  end
end
