# frozen_string_literal: true

source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

if ENV["SOLIDUS_BRANCH"]
  gem "solidus", github: "solidusio/solidus", branch: ENV.fetch("SOLIDUS_BRANCH")
else
  gem "solidus", "~> #{ENV.fetch("SOLIDUS_VERSION", "4.8")}.0"
end

rails_version = ENV.fetch("RAILS_VERSION", "8.1")
rails_gem_version = Gem::Version.new(rails_version)
rails_minor = rails_gem_version.segments.first(2).join(".")
rails_minimum = {"8.0" => "8.0.5.2", "8.1" => "8.1.4.1"}.fetch(rails_minor) do
  raise ArgumentError, "RAILS_VERSION must select Rails 8.0 or 8.1"
end
gem "rails", "~> #{rails_minor}.0", ">= #{rails_minimum}"
# Active Support 8.0 passes quirks_mode, which JSON 3 rejects.
gem "json", "< 3" if rails_minor == "8.0"
gem "image_processing", ">= 2.0.3", "< 3"
gem "sqlite3", "~> 2.0"

gem "csv" if Gem.ruby_version >= Gem::Version.new("3.4")

gemspec

group :development, :test do
  gem "bundler-audit", "~> 0.9"
  gem "capybara", "~> 3.29"
  gem "capybara-screenshot", "~> 1.0"
  gem "database_cleaner-active_record", "~> 2.0"
  gem "factory_bot_rails", "~> 6.0"
  gem "ffaker", "~> 2.13"
  gem "puma", "~> 8.1", ">= 8.1.2"
  gem "faraday-retry", "~> 2.4"
  gem "mutant-rspec", "~> 0.17.0"
  gem "rantly", "~> 3.0"
  gem "rspec", "~> 3.13"
  gem "rspec-rails", ">= 5.0", "< 7.0"
  gem "rspec_junit_formatter", "~> 0.6"
  gem "selenium-webdriver", "~> 4.11"
  gem "simplecov", "~> 0.22"
  gem "simplecov-lcov", "~> 0.9"
  gem "standard", "~> 1.57"
end
