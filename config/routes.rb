Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  namespace :api do
    namespace :v1 do
      get "wiki_posts/xml", to: "wiki_posts#xml_index"
      get "wiki_posts/csv", to: "wiki_posts#csv_index"
      resources :wiki_posts
    end
    namespace :v2 do
      resources :wiki_posts
    end
  end
end
