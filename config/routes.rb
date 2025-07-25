Rails.application.routes.draw do
  get "pages/home"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  # get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  root "pages#home"
  resources :authors
  resources :books
  get '/authors/:id', to: 'authors#show', defaults: {format: :json}
  get '/books/:id', to: 'books#show', defaults: {format: :json}
  get '/authors', to: 'authors#index', defaults: {format: :json}
  get '/books', to: 'books#index', defaults: { format: :json }
  get '/authors', to: 'authors#index', defaults: { format: :json }

end
