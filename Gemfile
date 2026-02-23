source 'https://rubygems.org'

ruby '3.2.2'

gem 'rails', '7.1.5.1'
gem 'bootsnap', require: false
gem 'puma', '~> 6.0'

# Database
gem 'mysql2', '~> 0.5.3'

# Assets
gem 'sprockets-rails'
gem 'importmap-rails'

# Views
gem 'haml', '~> 6.0'
gem 'haml-rails', '~> 2.1'

# Tags
gem 'acts-as-taggable-on', '~> 10.0'

# Validation
gem 'validates_email_format_of', '~> 1.8'

group :development, :test do
  gem 'annotate'
  gem 'shoulda-matchers', '~> 5.0'
  gem 'listen'
  gem 'debug'
end

group :production do
  gem 'unicorn'
end
