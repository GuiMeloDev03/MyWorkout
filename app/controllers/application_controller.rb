class ApplicationController < ActionController::Base
  allow_browser versions: :modern

  include Pundit::Authorization

  before_action :authenticate_user!
  before_action :configure_permitted_parameters, if: :devise_controller?

  helper_method :admin_user?

  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized

  private

  def user_not_authorized
    flash[:alert] = "Você não está autorizado a realizar esta ação."
    redirect_back(fallback_location: root_path)
  end

  def admin_user?
    current_user&.is_admin?
  end

  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [ :nome ])

    devise_parameter_sanitizer.permit(:account_update, keys: [ :nome ])
  end
end
