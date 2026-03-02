Rails.application.routes.draw do
  root to: redirect('/airlines?name=air')
  get '/airlines', to: 'airlines#index'
  get '/airlines/:code', to: 'airlines#details', as: :airline
end