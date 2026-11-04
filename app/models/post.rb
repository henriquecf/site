class Post < ApplicationRecord
  # "file" posts come from db/posts/ on deploy; "api" posts are owned by the
  # publishing API, and posts:load leaves them alone.
  SOURCES = %w[ file api ].freeze

  # The slug is a URL segment and, via posts:pull, a filename in db/posts/.
  SLUG_FORMAT = /\A[a-z0-9]+(?:[-_][a-z0-9]+)*\z/

  validates :title, presence: true
  validates :slug, presence: true, uniqueness: true, format: { with: SLUG_FORMAT }
  validates :body, presence: true
  validates :source, inclusion: { in: SOURCES }
  validate :times_are_readable

  scope :published, -> { where.not(published_at: nil).where(published_at: ..Time.current).order(published_at: :desc) }
  scope :search, ->(query) {
    where("title LIKE :q OR description LIKE :q", q: "%#{query}%")
  }

  before_validation :generate_slug, on: :create

  def published?
    published_at.present? && published_at <= Time.current
  end

  def status
    if published_at.nil?
      "draft"
    elsif published?
      "published"
    else
      "scheduled"
    end
  end

  def preview_token
    signed_id(purpose: :preview, expires_in: 30.days)
  end

  def body_html
    markdown = Redcarpet::Markdown.new(
      MarkdownRenderer.new(with_toc_data: true),
      fenced_code_blocks: true,
      autolink: true,
      tables: true,
      strikethrough: true,
      footnotes: true,
      highlight: true
    )
    markdown.render(body).html_safe
  end

  def description_or_fallback
    description.presence || ActionController::Base.helpers.strip_tags(body_html).truncate(160)
  end

  def word_count
    body.split(/\s+/).size
  end

  def modified_at
    content_modified_at || published_at
  end

  def og_image
    og_image_url.presence || OgImageGenerator.call(self)
  end

  private

  # A time Rails can't parse ("now", "2026-13-45") casts to nil, which would
  # quietly turn a live post into a draft. Refuse it instead.
  def times_are_readable
    %i[ published_at content_modified_at ].each do |attribute|
      raw = read_attribute_before_type_cast(attribute)
      errors.add(attribute, "is not a valid time") if raw.present? && self[attribute].nil?
    end
  end

  def generate_slug
    self.slug = title.parameterize if title.present? && slug.blank?
  end
end
