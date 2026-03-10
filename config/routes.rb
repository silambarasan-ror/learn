Rails.application.routes.draw do
  root "users#welcome"
  get 'chat/index'
  get 'chat/ask'
  get 'login', to: "users#login"
  post 'login', to: "users#authenticate"
  
  get "logout", to: "users#logout", as: :logout
  resources :users
  # For details on the DSL available within this file, see https://guides.rubyonrails.org/routing.html
end
