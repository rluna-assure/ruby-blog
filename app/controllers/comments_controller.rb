class CommentsController < ApplicationController
  def create
    @post = Post.published.find_by!(slug: params[:post_slug])
    @comment = @post.comments.build(comment_params)
    @comment.user = current_user if logged_in?

    if @comment.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to post_path(@post), notice: "Comentario enviado; se publicará tras moderación." }
      end
    else
      respond_to do |format|
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace(
            "comment_form",
            partial: "comments/form",
            locals: { post: @post, comment: @comment }
          ), status: :unprocessable_entity
        end
        format.html { redirect_to post_path(@post), alert: "No se pudo enviar el comentario." }
      end
    end
  end

  private

  def comment_params
    params.require(:comment).permit(:body, :author_name)
  end
end
