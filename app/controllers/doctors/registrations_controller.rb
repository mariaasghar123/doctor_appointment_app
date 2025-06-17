class Doctors::RegistrationsController < Devise::RegistrationsController
  # your custom code (if any)
  protected
  def after_sign_up_path_for(resource)
    doctor_dashboard_path 
  end

end
