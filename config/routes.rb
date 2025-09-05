Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
  get '/api/v1/health', to: 'health#show'

  namespace :api do
    namespace :v1 do
      resources :menu_items, only: [:index, :show]
      resources :specials, only: [:index, :show]
      resources :restaurant_bookings, only: [:create, :index, :show]
      resources :rooms, only: [:index, :show]
      resources :room_bookings, only: [:create, :index, :show]
    end
  end
end
