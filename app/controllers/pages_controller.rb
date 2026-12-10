class PagesController < ApplicationController
  def home
    @recent_posts = Post.numbered.limit(4)
  end

  def uses
  end

  def design
  end

  def resume
    @profile = Profile
    @recent_posts = Post.numbered.limit(5)
  end
end
