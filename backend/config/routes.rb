Rails.application.routes.draw do
  root to: "storefront#show"

  namespace :api do
    namespace :v1 do
      get "health", to: "health#show"

      resources :categories, only: %i[index show]
      resources :products, only: %i[index show]
      resources :homepage_sections, only: %i[index show]

      post "register", to: "registrations#create"
      post "login", to: "sessions#create"
      get "me", to: "me#show"
      patch "me", to: "me#update"
      namespace :admin do
        post "login", to: "sessions#create"
        get "me", to: "me#show"
        get "dashboard", to: "dashboard#show"
        resources :products, only: %i[index update]
        resources :orders, only: %i[index show update]
      end
      resources :addresses, controller: :customer_addresses, only: %i[index show create update destroy]

      resource :cart, only: %i[show create], controller: :cart do
        post "items", to: "cart_items#create"
        patch "items/:id", to: "cart_items#update"
        delete "items/:id", to: "cart_items#destroy"
        post "checkout", to: "orders#create"
      end

      resources :orders, only: %i[index show]
    end
  end
end
