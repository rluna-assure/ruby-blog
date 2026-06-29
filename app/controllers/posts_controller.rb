class PostsController < ApplicationController
  def index
    scope = Post.published
      .filtered_by(category: params[:category], tag: params[:tag], author: params[:author])
      .includes(:user, :category)
      .recent_first

      @pagy, @posts = pagy(scope)

      respond_to do |format|
        format.html
        format.turbo_stream
      end
  end

  def show
    @post = Post.published.includes(:user, :category, :tags).find_by!(slug: params[:slug])
    @comments = @post.comments.approved.includes(:user).recent_first
  end
end
