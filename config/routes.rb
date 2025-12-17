Rails.application.routes.draw do
  resources :profiles
  resources :recipes
  resources :ingredients
  # get "auth/role_selection_signup"
  # get "auth/role_selection_login"
  devise_for :users
  get "pages/home"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  root 'pages#home'
  get '/role-selection/signup', to: 'auth#role_selection_signup', as: 'role_selection_signup_page'
  get '/role-selection/login', to: 'auth#role_selection_login', as: 'role_selection_login_page'
  
  # Custom routes for role-based login/signup
  devise_scope :user do
  get '/signup', to: 'devise/registrations#new', as: :role_selection_signup
  get '/login', to: 'devise/sessions#new', as: :role_selection_login

  # Optional: role-specific
  get '/signup/user', to: 'devise/registrations#new', defaults: { role: 'user' }, as: :user_signup
  get '/signup/admin', to: 'devise/registrations#new', defaults: { role: 'admin' }, as: :admin_signup
  get '/login/user', to: 'devise/sessions#new', defaults: { role: 'user' }, as: :user_login
  get '/login/admin', to: 'devise/sessions#new', defaults: { role: 'admin' }, as: :admin_login

  delete '/logout', to: 'devise/sessions#destroy', as: :logout
end

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
  
end
