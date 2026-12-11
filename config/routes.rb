Rails.application.routes.draw do
  mount RailsAdmin::Engine => '/admin', as: 'rails_admin'
  resources :people
  resources :books do
    resources :credits, only: [:index, :new, :create, :edit, :update, :destroy]
  end
  resources :songs
  resources :podcasts do
    resources :episodes, only: [:new, :create, :edit, :update, :destroy]
  end

  get "/people_explorer", to: "people_explorer#index", as: :people_explorer

  root "people_explorer#index"
end
