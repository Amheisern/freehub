Freehub::Application.routes.draw do

  resources :organizations

  # Authentication
  resources :users
  resource :session

  get '/activate/:activation_code' => 'users#activate', :as => :activate
  match '/forgot' => 'users#forgot', :as => :forgot, :via => [:get, :post]
  match '/reset/:reset_code' => 'users#reset', :as => :reset, :constraints => { :reset_code => /\w+/ }, :via => [:get, :post]

  # Organization-scoped routes
  scope ':organization_key' do
    resources :tags, :only => :show

    resources :people do
      collection do
        get :auto_complete_for_person_full_name
      end

      resources :visits
      resources :services
      resources :notes
      resources :taggings, :only => [:index, :create, :destroy]
    end

    # Day visits
    get 'visits/:year/:month/:day' => 'visits#day', :as => :day_visits,
          :constraints => { :year => /\d{4}/, :day => /\d{1,2}/, :month => /\d{1,2}/ }

    # Reports
    get 'reports' => 'reports#index', :as => :reports
    get 'reports/:action' => 'reports', :as => :report

    # Organization show/edit/update/destroy
    match '' => 'organizations#show', :as => :organization_key, :via => :get
    match '' => 'organizations#update', :via => :put
    match '' => 'organizations#destroy', :via => :delete
    match 'edit' => 'organizations#edit', :as => :edit_organization_key, :via => :get
  end

  # Root
  root :to => 'organizations#index'

  # Legacy catch-all routes (remove these eventually)
  # match ':controller/:action/:id(.:format)'
end
