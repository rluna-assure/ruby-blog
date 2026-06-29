module Admin
  class CommentsController < BaseController
    before_action :require_admin
    before_action :set_comment, only: %i[approve destroy]

    def index
      scope = Comment.includes(:post, :user).recent_first
      scope = scope.pending if params[:filter] == "pending"
      @pagy, @comments = pagy(scope)
    end

    def approve
      @comment.update!(approved: true)
      redirect_to admin_comments_path, notice: "Comentario aprobado."
    end

    def destroy
      @comment.destroy
      redirect_to admin_comments_path, notice: "Comentario eliminado."
    end

    private

    def set_comment
      @comment = Comment.find(params[:id])
    end
  end
end
