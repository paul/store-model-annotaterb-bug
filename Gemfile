source "https://rubygems.org"

# Bundle edge Rails instead: gem "rails", github: "rails/rails", branch: "main"
gem "rails", "~> 8.0"
# The modern asset pipeline for Rails [https://github.com/rails/propshaft]
gem "propshaft", "~> 1.3"
# Use sqlite3 as the database for Active Record
gem "sqlite3", "~> 2.8"
# Use the Puma web server [https://github.com/puma/puma]
gem "puma", "~> 7.1"
# Use JavaScript with ESM import maps [https://github.com/rails/importmap-rails]
gem "importmap-rails", "~> 2.2"
# Hotwire's SPA-like page accelerator [https://turbo.hotwired.dev]
gem "turbo-rails", "~> 2.0"
# Hotwire's modest JavaScript framework [https://stimulus.hotwired.dev]
gem "stimulus-rails", "~> 1.3"
# Use Dart SASS [https://github.com/rails/dartsass-rails]
gem "dartsass-rails", "~> 0.5"

# Use Active Model has_secure_password [https://guides.rubyonrails.org/active_model_basics.html#securepassword]
# gem "bcrypt", "~> 3.1.7"

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem "tzinfo-data", platforms: %i[ windows jruby ]

# Use the database-backed adapters for Rails.cache, Active Job, and Action Cable
gem "solid_cache", "~> 1.0"
gem "solid_queue", "~> 1.2"
gem "solid_cable", "~> 3.0"

# Reduces boot times through caching; required in config/boot.rb
gem "bootsnap", "~> 1.19", require: false

# Deploy this application anywhere as a Docker container [https://kamal-deploy.org]
gem "kamal", "~> 2.10", require: false

# Add HTTP asset caching/compression and X-Sendfile acceleration to Puma [https://github.com/basecamp/thruster/]
gem "thruster", "~> 0.1", require: false

# Use Active Storage variants [https://guides.rubyonrails.org/active_storage_overview.html#transforming-images]
# gem "image_processing", "~> 1.2"

group :development, :test do
  # See https://guides.rubyonrails.org/debugging_rails_applications.html#debugging-with-the-debug-gem
  gem "debug", "~> 1.11", platforms: %i[ mri windows ], require: "debug/prelude"

  # Static analysis for security vulnerabilities [https://brakemanscanner.org/]
  gem "brakeman", "~> 7.1", require: false

  # Omakase Ruby styling [https://github.com/rails/rubocop-rails-omakase/]
  gem "rubocop-rails-omakase", "~> 1.1", require: false
end

group :development do
  # Use console on exceptions pages [https://github.com/rails/web-console]
  gem "web-console", "~> 4.2"
end
gem "dry-auto_inject", "~> 1.1"
gem "dry-container", "~> 0.11"
gem "dry-monads", "~> 1.9"
gem "dry-schema", "~> 1.14"
gem "dry-transaction", "~> 0.16"
gem "dry-transaction-extra", "~> 0.1"
gem "dry-types", "~> 1.8"
gem "dry-validation", "~> 1.11"
gem "phlex", "~> 2.3"
gem "phlex-rails", "~> 2.3"
gem "progress_bar", "~> 1.3"
gem "http", "~> 5.3"

group :development, :test do
  gem "awesome_print", "~> 1.9"
  gem "hotwire-spark", "~> 0.1"
  gem "rspec", "~> 3.13"
  gem "rspec-rails", "~> 8.0"
  gem "factory_bot_rails", "~> 6.5"
  gem "faker", "~> 3.5"
  gem "bundle-audit", "~> 0.2", require: false
  gem "database_consistency", "~> 2.1", require: false
  gem "reek", "~> 6.5", require: false
  gem "rubocop", "~> 1.82", require: false
  gem "rubocop-factory_bot", "~> 2.28", require: false
  gem "rubocop-performance", "~> 1.26", require: false
  gem "rubocop-rails", "~> 2.34", require: false
  gem "rubocop-rspec", "~> 3.8", require: false
  gem "rubocop-rspec_rails", "~> 2.32", require: false
end

group :development do
  gem "annotaterb", "~> 4.20"
  gem "pessimize", "~> 0.5"
  gem "rails-erd", "~> 1.7"
  gem "overmind", "~> 2.5"
  gem "ruby-lsp", "~> 0.26", require: false
end

gem "store_model", "~> 4.4"
