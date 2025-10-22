Rails.application.routes.draw do
  root "top#main"

  get "login" => "sessions#new"
  post "login" => "sessions#create"
  delete "logout" => "sessions#destroy"

  resources :users
  resources :tweets
  resources :likes, only: [:create, :destroy]
  resources :profiles   # ←ここを変更（:edit, :update制限を外す）
end
