Rails.application.routes.draw do
  devise_for :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
  root to: "pages#home"
  get 'home', to: "pages#home"

  resources :courses do
    resources :slots, only: [:new, :create, :destroy] do
      resources :bookings, only: [:create, :destroy]
    end

    # loads slots for a specific date via AJAX
    get "slots/available", to: "slots#available", as: :available_slots
  end

  # player sees all their own bookings
  resources :bookings, only: [:index, :show, :destroy] do
    member do
      get  :payment
      post :confirm
    end
  end

  resources :posts

  # Stripe webhook
  post "/webhooks/stripe", to: "webhooks#create"
end
