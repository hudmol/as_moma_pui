ArchivesSpace::Application.routes.draw do
  [AppConfig[:frontend_proxy_prefix], AppConfig[:frontend_prefix]].uniq.each do |prefix|
    scope prefix do
      resources :public_content
      match('public_content/index' => 'public_content#index', :via => [:get])
#      match('public_content/:id/edit' => 'public_content#edit', :via => [:get])
    end
  end
end
