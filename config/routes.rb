Rails.application.routes.draw do
  get "ping", to: "ping#index"
  get "deploy_info", to: "ping#deploy_info"
  get "/healthcheck/live", to: proc { [200, {}, %w[OK]] }
  get "/healthcheck/ready", to: GovukHealthcheck.rack_response

  get "/accessibility", to: "pages#accessibility"
  get "/search", to: "searches#new"
  get "/search_results", to: "searches#results"

  get "/cookie_consent", to: "pages#cookie_consent"
  get "/cookies/:consent" => "cookies#update"
  post "/cookies" => "cookies#update"

  resources :cases, param: :account_number, only: [:show]

  namespace :admin do
    get "/", to: "sessions#new"
    post "/", to: "sessions#create", as: :login
    delete "logout", to: "sessions#destroy", as: :logout
    get "logout", to: "sessions#destroy"

    get "/upload", to: "uploads#new"
    post "/upload", to: "uploads#create"
  end

  get "/404", to: "errors#not_found"
  get "/500", to: "errors#internal_error"

  root to: "pages#homepage"
end
