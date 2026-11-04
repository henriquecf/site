class Api::V1::PostsController < Api::V1::BaseController
  before_action :set_post, only: %i[ show update ]

  def index
    @posts = Post.order(updated_at: :desc)
  end

  def show
  end

  def create
    @post = Post.new(post_params.merge(source: "api"))

    if @post.save
      refresh_sitemap if @post.published?
      render :show, status: :created, location: api_v1_post_url(slug: @post.slug)
    else
      render_errors @post
    end
  end

  def update
    # Slugs are permanent here: a file-backed post renamed through the API
    # would come back under its old slug on the next deploy's posts:load.
    if post_params.key?(:slug) && post_params[:slug] != @post.slug
      return render json: { errors: [ "Slug can't be changed" ] }, status: :unprocessable_content
    end

    was_published = @post.published?

    if @post.update(post_params.merge(source: "api"))
      refresh_sitemap if was_published || @post.published?
      render :show
    else
      render_errors @post
    end
  end

  private

  def set_post
    @post = Post.find_by!(slug: params[:slug])
  end

  def post_params
    params.expect(post: %i[ title slug description body published_at content_modified_at linkedin_body x_body og_image_url ])
  end

  # The recurring job regenerates the sitemap every six hours; run it now so
  # a post that just went live (or came down) doesn't wait for the next pass.
  def refresh_sitemap
    GenerateSitemapsJob.perform_later
  end
end
