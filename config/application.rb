require_relative "boot"

require "rails/all"

Bundler.require(*Rails.groups)

module Freehub
  class Application < Rails::Application
    config.load_defaults 7.0
    
    config.autoload_paths += %W(#{config.root}/lib)
    
    config.time_zone = 'Pacific Time (US & Canada)'
    
    config.encoding = "utf-8"
    
    config.filter_parameters += [:password, :password_confirmation]
  end
end
