# app/controllers/doctors_controller.rb
class DoctorsController < ApplicationController
  def dashboard
   @doctors = current_doctor
   @today_appointments_count = current_doctor.appointments
                                .where(appointment_date: Date.today)
                                .count
  end
  def my_appointments
    @appointments = current_doctor.appointments.includes(:patient)
  end
   def index 
     @doctors = Doctor.all
   end
end
