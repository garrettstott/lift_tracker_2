Rails.application.routes.draw do
  devise_for :users
  mount RailsIcons::Engine, at: '/rails_icons'
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  resources :workouts do
    post :add_lift, on: :collection
    collection do
      post "/workouts/:id/lift_types/:lift_id/add_lift_set", to: "workouts#add_lift_set", as: :add_lift_set
      delete "/workouts/:id/lift_types/:lift_id", to: "workouts#destroy_lift", as: :destroy_lift
      delete "/workouts/:id/lift_sets/:lift_set_id", to: "workouts#destroy_lift_set", as: :destroy_lift_set
    end
  end

  resources :lift_types
  resources :workout_types

  # Defines the root path route ("/")
  root "workouts#index"
end
