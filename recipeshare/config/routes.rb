Rails.application.routes.draw do
  devise_for :users, controllers: {
    registrations: "devise/registrations",
    sessions: "devise/sessions"
  }

  root to: "home#index"

  resources :recipes do
    resources :comments, only: %i[create destroy]
  end

  resources :users, only: %i[show]
  resources :categories, only: %i[show]

  get "search", to: "search#index"

  get "up" => "rails/health#show", as: :rails_health_check
end
