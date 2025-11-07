Rails.application.routes.draw do
  get "/hello", to: "application#hello"

  resources :employees
  resources :shifts
  resources :assignments
end
