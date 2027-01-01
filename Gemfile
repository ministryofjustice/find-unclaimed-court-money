source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby file: ".ruby-version"

gem "rails", "8.1.4.1"

gem "activerecord-import", ">= 2.3.0"
gem "bcrypt"
gem "csv"
gem "govuk_app_config", ">= 10.2.0"
gem "govuk-components", "~> 6.3"
gem "govuk_design_system_formbuilder"
gem "pagy"
gem "pg"
gem "puma", "~> 8.0", ">= 8.0.6"
gem "sentry-rails", "~> 7.0", ">= 7.0.0"
gem "sentry-ruby"
gem "tzinfo-data", platforms: %i[mingw mswin x64_mingw jruby]

gem "cssbundling-rails", "~> 1.4"
gem "jsbundling-rails", "~> 1.3"
gem "sprockets", "~> 4.3", ">= 4.3.0"
gem "sprockets-rails", "~> 3.5"

group :test do
  gem "database_cleaner-active_record"
  gem "rails-controller-testing"
  gem "simplecov", require: false
  gem "simplecov-json", require: false
end

group :development, :test do
  gem "brakeman", require: false
  gem "capybara"
  gem "capybara-screenshot-diff", "~> 1.15"
  gem "chunky_png"
  gem "debug", platforms: %i[mri mingw x64_mingw]
  gem "factory_bot_rails"
  gem "rspec-rails"
  gem "rubocop-govuk", require: false
  gem "selenium-webdriver"
end

group :development do
  gem "better_errors"
  gem "binding_of_caller"
end
