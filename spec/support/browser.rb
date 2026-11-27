# frozen_string_literal: true

require "capybara/rspec"
require "capybara-screenshot/rspec"
require "spree/testing_support/capybara_ext"

Capybara.default_max_wait_time = 10
Capybara.server = :puma, {Silent: true}
Capybara.javascript_driver = ENV.fetch("CAPYBARA_JAVASCRIPT_DRIVER", "solidus_chrome_headless").to_sym

Capybara.register_driver(:solidus_chrome_headless) do |app|
  driver = Capybara.drivers[:selenium_chrome_headless].call(app)
  window_size = ENV.fetch("CAPYBARA_WINDOW_SIZE", "1920x1080").tr("x", ",")
  driver.options.fetch(:options).add_argument("--window-size=#{window_size}")
  # Chrome 158 rejects the wildcard origin in Capybara 3.40's storage reset.
  driver.define_singleton_method(:reset!) { quit }
  driver
end

Capybara::Screenshot.register_driver(:solidus_chrome_headless) do |driver, path|
  driver.browser.save_screenshot(path)
end

RSpec.configure do |config|
  config.when_first_matching_example_defined(type: :system) do
    config.before(:suite) { Rails.application.precompiled_assets }
  end
end
