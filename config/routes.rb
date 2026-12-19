Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # www served every page a second time, canonical to itself, and Google kept some there: one address per page.
  # A 308 for the other methods, which a 301 would turn into a GET (a form, the publishing API).
  constraints(host: "www.hencf.org") do
    bare_domain = ->(_params, request) { "https://hencf.org#{request.fullpath}" }
    get "(*path)", format: false, to: redirect(bare_domain, status: 301)
    match "(*path)", via: %i[post put patch delete], format: false, to: redirect(bare_domain, status: 308)
  end

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  get "sitemap.xml", to: "sitemaps#show", defaults: { format: :xml }
  get "sitemaps/static.xml", to: "sitemaps#static", defaults: { format: :xml }
  get "llms.txt", to: "llms#show", defaults: { format: :text }
  get "llms-full.txt", to: "llms#full", defaults: { format: :text }

  get "uses", to: "pages#uses"
  get "design", to: "pages#design"
  get "resume", to: "pages#resume"
  get "blog", to: "posts#index", as: :blog
  get "blog/feed", to: "posts#feed", as: :blog_feed
  get "blog/preview/:token", to: "posts#preview", as: :post_preview
  get "blog/:slug", to: "posts#show", as: :post
  get "blog/:slug/share", to: "posts#share", as: :post_share

  namespace :api, defaults: { format: :json } do
    namespace :v1 do
      resources :posts, only: %i[ index show create update ], param: :slug
      resources :uploads, only: :create
    end
  end

  get "chat", to: "chats#show"
  post "chat/messages", to: "messages#create", as: :chat_messages
  delete "chat", to: "chats#destroy"

  root "pages#home"
end
