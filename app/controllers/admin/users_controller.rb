module Admin
  class UsersController < BaseController
    before_action :require_admin
    before_action :set_user, only: %i[edit update destroy activate deactivate]

    def index
      @pagy, @users = pagy(User.order(:name))
    end

    def new
      @user = User.new(role: :author)
    end

    def create
      @user = User.new(user_params)
      if @user.save
        redirect_to admin_users_path, notice: "Usuario dado de alta."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit; end

    def update
      if @user.update(user_params_for_update)
        redirect_to admin_users_path, notice: "Usuario actualizado."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      if @user == current_user
        redirect_to admin_users_path, alert: "No puedes eliminar tu propia cuenta."
      elsif @user.posts.exists?
        redirect_to admin_users_path, alert: "Tiene artículos: da de baja en lugar de eliminar."
      else
        @user.destroy
        redirect_to admin_users_path, notice: "Usuario eliminado."
      end
    end

    def activate
      @user.update!(active: true)
      redirect_to admin_users_path, notice: "Usuario reactivado."
    end

    def deactivate
      if @user == current_user
        redirect_to admin_users_path, alert: "No puedes darte de baja a ti mismo."
      else
        @user.update!(active: false)
        redirect_to admin_users_path, notice: "Usuario dado de baja."
      end
    end

    private

    def set_user
      @user = User.find(params[:id])
    end

    def user_params
      params.require(:user).permit(:name, :email, :role, :password, :password_confirmation)
    end

    # En edición, la contraseña es opcional: solo se cambia si se rellena.
    def user_params_for_update
      permitted = user_params
      if permitted[:password].blank?
        permitted.except(:password, :password_confirmation)
      else
        permitted
      end
    end
  end
end
