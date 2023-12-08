Rails.application.routes.draw do
  devise_for :users
  resources :events do
    member do
      post 'join'
    end
  end

  root "home#index"
end
