Rails.application.routes.draw do
  post "/graphql", to: "graphql#execute"
  devise_for :users,
    controllers: {
      sessions: 'users/sessions'
    },
    defaults: { format: :json }
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"

  namespace :api do
    resources :products
    resources :orders, only: [:create, :update]
    resources :users, only: [:index]

    namespace :admin do
      resources :orders, only: [:index, :show, :update]
    end
  end

  get 'dashboard', to: 'dashboard#index'
end
