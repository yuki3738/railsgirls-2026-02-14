Rails.application.routes.draw do
  root "pages#home"

  resources :ideas do
    resources :comments, only: [:create, :destroy]
  end

  get "pages/about", to: "pages#about", as: :pages_about

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # PWA routes (disabled by default)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
end
