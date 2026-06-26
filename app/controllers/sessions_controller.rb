class SessionsController < ApplicationController
  def new
    redirect_to after_login_path(current_user) if logged_in?
  end

  def create
    user = User.active.find_by(email: params[:email].to_s.strip.downcase)

    if user&.authenticate(params[:password])
      reset_session
      session[:user_id] = user.id
      redirect_to after_login_path(user), notice: "Welcome #{user.name}!"
    else
      flash.now[:alert] = "email invalida"
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    reset_session
    redirect_to root_path, notice: "session closed!"
  end

  private

  def after_login_path(user)
    user.user? ? root_path : admin_root_path
  end
end
