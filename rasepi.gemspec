# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "rasepi"
  spec.version       = "1.0.0"
  spec.authors       = ["RasepiHQ"]
  spec.email         = ["support@rasepi.com"]

  spec.summary       = "Official Ruby client library for the Rasepi API"
  spec.description   = "Multilingual-first collaborative documentation platform SDK with OAuth, block-level translation, and full API coverage"
  spec.homepage      = "https://github.com/RasepiHQ/rasepi-ruby"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 3.1"

  spec.metadata["homepage_uri"]    = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/RasepiHQ/rasepi-ruby"
  spec.metadata["changelog_uri"]   = "https://github.com/RasepiHQ/rasepi-ruby/blob/main/CHANGELOG.md"

  spec.files = Dir["lib/**/*", "README.md", "LICENSE"]

  spec.add_dependency "faraday", "~> 2.0"
  spec.add_dependency "json", "~> 2.0"
end
