module Admin
  class BaseController < ApplicationController
    layout "admin"

    before_action :require_login
    before_action :require_staff

    private

    # Solo author o admin acceden al panel; un "user" (lector) no.
    def require_staff
      return if current_user&.author? || current_user&.admin?
      redirect_to root_path, alert: "No tienes acceso al panel de administración."
    end

    # Acciones reservadas a administradores (usuarios, moderación).
    def require_admin
      return if current_user&.admin?
      redirect_to admin_root_path, alert: "Solo los administradores pueden hacer esto."
    end
  end
end
