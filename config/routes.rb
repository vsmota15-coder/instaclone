Rails.application.routes.draw do
  namespace :admin do
      resources :comments
      resources :likes
      resources :posts
      resources :users

      root to: "comments#index"
    end
  # mount RailsAdmin::Engine => "/admin", as: "rails_admin"
  get "profiles/index"
 resources :likes, only: [ :create, :destroy ]
  resources :comments
  devise_scope :user do
    get "/users", to: "devise/registrations#new"
    get "/users/password", to: "devise/passwords#new"
    get "/users/sign_out", to: "devise/sessions#destroy"
  end
    devise_for :users, controllers: {
        registrations: "users/registrations"
      }
  resources :users, only: [ :show ]

  post "users/:id/follow", to: "users#follow", as: "follow"
  post "users/:id/unfollow", to: "users#unfollow", as: "unfollow"
  post "users/:id/accept", to: "users#accept", as: "accept"
  post "users/:id/decline", to: "users#decline", as: "decline"
  post "users/:id/cancel", to: "users#cancel", as: "cancel"


  get "home/about"
  get "posts/myposts"
  resources :posts
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

   # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
   # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
   # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

   # Defines the root path route ("/")
   root "posts#index"
end
