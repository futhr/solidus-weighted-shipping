# frozen_string_literal: true

require_relative "lib/solidus_weighted_shipping/version"

Gem::Specification.new do |spec|
  spec.name = "solidus_weighted_shipping"
  spec.version = SolidusWeightedShipping::VERSION
  spec.authors = ["Torsten Rüger", "Tobias Bohwalli"]
  spec.email = ["torsten@villataika.fi", "hi@futhr.io"]

  spec.summary = "Weight-based shipping rates for Solidus"
  spec.description = "Shipping rates for Solidus based on package weight, item size limits, handling fees, and order-level free shipping."
  spec.homepage = "https://github.com/futhr/solidus-weighted-shipping"
  spec.license = "BSD-3-Clause"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "#{spec.homepage}/tree/main"
  spec.metadata["changelog_uri"] = "#{spec.homepage}/blob/main/CHANGELOG.md"
  spec.metadata["documentation_uri"] = "#{spec.homepage}/blob/main/docs/README.md"
  spec.metadata["bug_tracker_uri"] = "#{spec.homepage}/issues"
  spec.metadata["allowed_push_host"] = "https://rubygems.org"
  spec.metadata["rubygems_mfa_required"] = "true"

  spec.required_ruby_version = Gem::Requirement.new(">= 3.3")

  spec.files = Dir.chdir(__dir__) do
    Dir["app/**/*.rb", "config/locales/*.yml", "docs/**/*.md", "lib/**/*.{rb,rake}"].sort +
      %w[CHANGELOG.md CONTRIBUTING.md LICENSE.md README.md SECURITY.md solidus_weighted_shipping.gemspec]
  end
  spec.require_paths = ["lib"]

  spec.add_dependency "bigdecimal", ">= 3.1", "< 5"
  # Keep the patched releases available in each supported Solidus series.
  spec.add_dependency "solidus_core", ">= 4.6.6", "< 5",
    "!= 4.7.0", "!= 4.7.1", "!= 4.7.2", "!= 4.7.3", "!= 4.8.0", "!= 4.8.1"
  spec.add_dependency "solidus_support", ">= 0.12", "< 1"
end
