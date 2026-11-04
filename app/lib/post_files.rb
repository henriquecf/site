require "net/http"

# The db/posts/<slug>.yml + <slug>.md pairs. posts:load reads them into the
# database on every deploy; posts:pull writes the posts published through the
# API back out, so git keeps a copy of those too.
class PostFiles
  YAML_FIELDS = %w[ title published_at content_modified_at description linkedin_body x_body og_image_url ].freeze
  TIME_FIELDS = %w[ published_at content_modified_at ].freeze

  def initialize(dir = Rails.root.join("db/posts"), out: $stdout)
    @dir = Pathname(dir)
    @out = out
  end

  # Creates or updates a post per file pair. Posts whose record says source
  # "api" are skipped: the API owns them, and a deploy mustn't undo what was
  # published through it. On a fresh database they're created like any other,
  # keeping the source their file records.
  def load
    Dir[@dir.join("*.yml")].sort.each do |yml_path|
      slug = File.basename(yml_path, ".yml")
      md_path = @dir.join("#{slug}.md")

      unless md_path.exist?
        @out.puts "Skipping #{slug} (missing #{slug}.md)"
        next
      end

      post = Post.find_by(slug: slug)

      if post&.source == "api"
        @out.puts "Skipping #{slug} (managed by the API)"
        next
      end

      data = YAML.safe_load_file(yml_path, permitted_classes: [ Time ])
      attributes = {
        title: data.fetch("title"),
        body: md_path.read,
        published_at: data["published_at"],
        content_modified_at: data["content_modified_at"],
        linkedin_body: data["linkedin_body"]&.strip,
        x_body: data["x_body"]&.strip,
        description: data["description"],
        og_image_url: data["og_image_url"],
        source: data.fetch("source", "file")
      }

      if post
        post.assign_attributes(attributes)
        if post.changed?
          post.save!
          @out.puts "Updated #{slug}"
        else
          @out.puts "Skipping #{slug} (unchanged)"
        end
      else
        Post.create!(attributes.merge(slug: slug))
        @out.puts "Created #{slug}"
      end
    end
  end

  # Writes a file pair for every post the API owns. It never deletes: the API
  # can't rename or delete posts, and pulling from the wrong SITE_URL mustn't
  # wipe the backup. File posts are already in git and left alone.
  def pull(site_url:, token:)
    slugs = get_json(URI.join(site_url, "/api/v1/posts"), token)
      .select { |summary| summary["source"] == "api" }
      .map { |summary| summary.fetch("slug") }

    slugs.each do |slug|
      raise "Refusing to write files for slug #{slug.inspect}" unless slug.match?(Post::SLUG_FORMAT)

      write get_json(URI.join(site_url, "/api/v1/posts/#{slug}"), token)
    end
  end

  private

  def write(post)
    slug = post.fetch("slug")
    data = YAML_FIELDS.index_with { |field| post[field] }
    TIME_FIELDS.each { |field| data[field] &&= Time.iso8601(data[field]).utc }

    @dir.join("#{slug}.yml").write(data.compact.merge("source" => "api").to_yaml.delete_prefix("---\n"))
    @dir.join("#{slug}.md").write(post.fetch("body"))
    @out.puts "Pulled #{slug}"
  end

  def get_json(uri, token)
    response = Net::HTTP.get_response(uri, "Authorization" => "Bearer #{token}", "Accept" => "application/json")
    raise "GET #{uri} failed: #{response.code} #{response.message}" unless response.is_a?(Net::HTTPSuccess)

    JSON.parse(response.body)
  end
end
