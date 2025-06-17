class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  #before_action :database_authenticatable
   before_action :configure_permitted_parameters, if: :devise_controller?
  def configure_permitted_parameters
     if resource_class == Doctor
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name, :specialization, :available_time])
    devise_parameter_sanitizer.permit(:account_update, keys: [:name, :specialization, :available_time])
     elsif
        resource_class == Patient
      devise_parameter_sanitizer.permit(:sign_up, keys: [:name, :age, :phone_number])
      devise_parameter_sanitizer.permit(:account_update, keys: [:name, :age, :phone_number])
    end
  end
end
