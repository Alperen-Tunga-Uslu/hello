Rails.application.routes.draw do

  # API rotalarımızı /api/v1 isim alanı (namespace) altına alıyoruz.
  namespace :api do
    namespace :v1 do

      # /api/v1/blogs
      resources :blogs do
        # Bir blog'a ait postları listelemek için
        # GET /api/v1/blogs/:blog_id/posts
        resources :posts, only: [:index, :create]
      end

      # /api/v1/posts (Tekil post işlemleri)
      resources :posts, only: [:show, :update, :destroy] do
        # Bir post'a ait yorumları listelemek için
        # GET /api/v1/posts/:post_id/comments
        resources :comments, only: [:index, :create]
      end

      # /api/v1/comments (Tekil comment işlemleri)
      resources :comments, only: [:show, :update, :destroy]

    end
  end
end