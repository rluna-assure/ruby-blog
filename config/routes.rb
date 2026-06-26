Rails.application.routes.draw do
  root "posts#index"
  # auth
  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy"

  # public
  resources :posts, only: %i[show], param: :slug do
    resources :comments, only: %i[create]
  end

  resources :categories, only: %i[show], param: :slug
  resources :tags,       only: %i[show], param: :slug
  resources :search,     only: %i[show]

  # admin
  namespace :admin do
    root "dashboard#show"

    resources :posts
    resources :categories
    resources :tags

    resources :comments, only: %i[index destroy] do
      member { patch :approve }
    end

    resources :users do
      member do
        patch :activate
        patch :deactivate
      end
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
