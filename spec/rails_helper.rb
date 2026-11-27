# frozen_string_literal: true

require "spec_helper"

ENV["RAILS_ENV"] = "test"

project_root = File.expand_path("..", __dir__)
dummy_root = File.expand_path(ENV.fetch("DUMMY_PATH", "spec/dummy"), project_root)
dummy_environment = File.join(dummy_root, "config/environment.rb")
unless File.exist?(dummy_environment)
  system(File.join(project_root, "bin/rake"), "extension:test_app") || abort("Test application creation failed")
end
require dummy_environment

ActiveRecord::Migration.maintain_test_schema!

require "rspec/rails"
require "database_cleaner/active_record"
require "factory_bot"
require "ffaker"
require "spree/testing_support/authorization_helpers"
require "spree/testing_support/factory_bot"
require "spree/testing_support/preferences"
require "spree/testing_support/url_helpers"

Dir[File.expand_path("support/**/*.rb", __dir__)].sort.each { |file| require file }

Rails.application.routes.append do
  get "/weighted-shipping-preview/:order_id",
    to: "solidus_weighted_shipping/test_preview#show"
end
Rails.application.reload_routes!

Spree::TestingSupport::FactoryBot.add_paths_and_load!

RSpec.configure do |config|
  config.infer_spec_type_from_file_location!
  config.use_transactional_fixtures = false
  config.include FactoryBot::Syntax::Methods
  config.include Spree::TestingSupport::Preferences
  config.include Spree::TestingSupport::UrlHelpers
  config.include ActiveJob::TestHelper

  cleaner = DatabaseCleaner[:active_record]
  config.before(:suite) { cleaner.clean_with(:truncation) }
  config.around do |example|
    cleaner.strategy = example.metadata[:js] ? :truncation : :transaction
    cleaner.cleaning { example.run }
  end
  config.before { ActiveJob::Base.queue_adapter = :test }
  config.after(:suite) { Rails.autoloaders.main.eager_load }
end
