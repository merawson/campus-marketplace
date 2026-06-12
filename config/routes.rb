Rails.application.routes.draw do
  root "home#index"

  get "/signup", to: "users#new"
  post "/users", to: "users#create"

  get "/login", to: "sessions#new"
  post "/login", to: "sessions#create"
  delete "/logout", to: "sessions#destroy"

  resources :items do
    resources :favorites, only: [ :create ]
  end

  resources :favorites, only: [ :index, :destroy ]
  resources :categories
end
