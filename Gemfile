# frozen_string_literal: true

source "https://rubygems.org"

gem "rails", "~> 8.0.2", ">= 8.0.2.1"
gem "pg"
gem "puma", ">= 5.0"
gem "tzinfo-data", platforms: %i[ windows jruby ]
gem "solid_cache"
gem "solid_queue"
gem "solid_cable"
gem "bootsnap", require: false
gem "kamal", require: false
gem "thruster", require: false
gem "active_model_serializers"

group :development, :test do
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"
  gem "rspec-rails", "~> 8.0.0"
  gem "pry", "~> 0.15.0"
  gem "faker"
  gem 'factory_bot_rails'
  gem "rubocop", require: false
  gem "rubocop-rails", require: false
  gem "brakeman", require: false
  gem "rubocop-rails-omakase", require: false
end
