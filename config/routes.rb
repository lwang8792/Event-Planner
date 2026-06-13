Rails.application.routes.draw do
  get "pages/home"
  root "pages#home"

  resources :categories

  resources :events do
    resources :registrations, only: [:create]
    resources :comments, only: [:create]
  end

  resources :registrations, only: [:destroy]
  resources :comments, only: [:edit, :update, :destroy]

  resources :users, only: [:new, :create]

  get "/signup", to: "users#new"

  get "/login", to: "sessions#new"
  post "/login", to: "sessions#create"
  delete "/logout", to: "sessions#destroy"

  get "/my_events", to: "users#my_events"

  get "up" => "rails/health#show", as: :rails_health_check
end