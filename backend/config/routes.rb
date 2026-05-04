Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      get "health", to: "health#show"

      resources :categories, only: %i[index show]
      resources :products, only: %i[index show]

      resource :cart, only: %i[show create], controller: :cart do
        post "items", to: "cart_items#create"
        patch "items/:id", to: "cart_items#update"
        delete "items/:id", to: "cart_items#destroy"
        post "checkout", to: "orders#create"
      end

      resources :orders, only: %i[show]
    end
  end
end
