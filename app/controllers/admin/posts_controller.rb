module Admin
  class PostsController < BaseController
    before_action :set_post, only: %i[edit update destroy]
    before_action :authorize_post!, only: %i[edit update destroy]

    def index
      scope = current_user.admin? ? Post.all : current_user.posts
      scope = scope.includes(:user, :category).order(created_at: :desc)
      @pagy, @posts = pagy(scope)
    end

    def new
      @post = current_user.posts.build
    end

    def create
      @post = current_user.posts.build(post_params)
      if @post.save
        redirect_to admin_posts_path, notice: "Artículo creado."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit; end

    def update
      if @post.update(post_params)
        redirect_to admin_posts_path, notice: "Artículo actualizado."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @post.destroy
      redirect_to admin_posts_path, notice: "Artículo eliminado."
    end

    private

    def set_post
      @post = Post.find_by!(slug: params[:id])
    end

    # Un autor solo gestiona sus propios artículos; el admin, todos (HU-1.2).
    def authorize_post!
      return if current_user.admin? || @post.user_id == current_user.id
      redirect_to admin_posts_path, alert: "Solo puedes gestionar tus propios artículos."
    end

    def post_params
      params.require(:post).permit(:title, :body, :category_id, :status, :cover_image, tag_ids: [])
    end
  end
end
