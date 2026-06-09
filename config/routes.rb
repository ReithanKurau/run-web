Rails.application.routes.draw do
  get 'admin_sessions/new'
  get 'admin_sessions/create'
  get 'admin_sessions/destroy'
  root "pages#home"

  get "/login", to: "admin_sessions#new"
  post "/login", to: "admin_sessions#create"
  delete "/logout", to: "admin_sessions#destroy"

  resources :chapters do
    resources :comments, only: [:create, :destroy]
  end
end
