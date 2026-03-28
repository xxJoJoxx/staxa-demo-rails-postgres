Rails.application.routes.draw do
  resources :contacts

  get "healthz", to: "health#show"

  root "contacts#index"
end
