Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
  get "/search", to: "songs#search"
  get "/songs/named/:name", to: "songs#search"

  # 7 CRUD routes generated
  # # Create
  # # 1. SEE the form
  # get "/songs/new", to: "songs#new", as: :new_song
  # # 2. receive the form
  # post "/songs", to: "songs#create", as: :songs
  # # Read
  # # 1. read all
  # get "/songs", to: "songs#index"
  # # Update
  # # 1. SEE the form
  # get "/songs/:id/edit", to: "songs#edit", as: :edit_song

  # # 2. read one
  # get "/songs/:id", to: "songs#show", as: :song
  # # 2. receive the form
  # patch "/songs/:id", to: "songs#update"
  # # Destroy
  # delete "/songs/:id", to: "songs#destroy"
  #
  resources :songs do
    # 1. SEE the form
    # 2. receive the form
    resources :reviews, only: [ :new, :create ]
  end
end
