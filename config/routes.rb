Rails.application.routes.draw do
  devise_for :users

  get 'tweets/:tweet_id/likes/:id' => 'likes#destroy'
  get 'tweets/:tweet_id/likes/:id' => 'likes#destroy'
  get 'post/roulette', to: 'post#roulette', as: 'roulette_post'
  resources :tweets
  
  resources :tweets do
    resources :likes, only: [:create, :destroy]
  end
  root 'hello#index'


end
