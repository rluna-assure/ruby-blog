class SearchesController < ApplicationController
  def show
    @query = params[:q].to_s.strip

    scope = Post.published.includes(:user, :category).recent_first
    scope = scope.search(@query) if @query.present?

    @pagy, @posts = pagy(scope)
  end
end
