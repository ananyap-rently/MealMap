class ApplicationController < ActionController::Base
  before_action :configure_permitted_parameters, if: :devise_controller?

  # Helper methods for checking roles
  def authorize_admin!
    unless current_user&.admin?
      redirect_to root_path, alert: "You are not authorized to access this page."
    end
  end

  def authorize_user!
    unless user_signed_in?
      redirect_to new_user_session_path, alert: "You must be logged in to access this page."
    end
  end
  protected
  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys:[:name, :email, :password, :password_confirmation, :role])
    devise_parameter_sanitizer.permit(:account_update, keys:[:name, :email, :password, :password_confirmation, :current_password])
  end
    # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

end
