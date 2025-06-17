class AppointmentsController < ApplicationController
   before_action :authenticate_patient!

    def index
      @appointments = current_patient.appointments.includes(:doctor)
    end

    def new
      @appointment = Appointment.new 
      @doctors = Doctor.all
    end

    def create 
      @appointment = current_patient.appointments.build(appointment_params)
      if @appointment.save 
        redirect_to appointments_path, notice: "Appointment Booked successfully"
      else 
        render :new
      end
    end

    private 
    def appointment_params
      params.require(:appointment).permit(:appointment_date, :doctor_id)
    end
end
