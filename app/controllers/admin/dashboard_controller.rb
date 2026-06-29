module Admin
  class DashboardController < BaseController
    def show
      if current_user.admin?
        @posts_count = Post.count
        @users_count = User.count
        @pending_comments = Comment.pending.count
      else
        @posts_count = current_user.posts.count
        @pending_comments = nil
        @users_count = nil
      end
    end
  end
end
