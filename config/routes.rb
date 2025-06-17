Rails.application.routes.draw do
  get "registrations/selection"
  #get "home/index"
  #devise_for :doctors
  #devise_for :patients
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
 #root "doctors/registrations#index"

  devise_for :doctors, controllers: {
  registrations: 'doctors/registrations',
  sessions:  'doctors/sessions'
 }

 devise_for :patients, controllers: {
  registrations: 'patients/registrations',
  sessions: 'patients/sessions'
 }
 # config/routes.rb (doctor)
  get "doctor/dashboard", to: "doctors#dashboard", as: :doctor_dashboard
  get "doctor/my_appointments", to: "doctors#my_appointments", as: :doctor_appointment
  get "doctors/index", to: "doctors#index", as: :index

 #root 'doctors#dashboard'

 #home page
 root 'home#index'
 #selection page
 get 'signup_selection', to: "registrations#selection", as: :signup_selection 
 get "login_selection", to: "registrations#login_selection", as: :login_selection

 #appointments
  resources :appointments, only: [:index, :new, :show, :create]
end
