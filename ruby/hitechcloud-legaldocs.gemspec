# frozen_string_literal: true

require_relative "lib/hitechcloud/legaldocs/version"

Gem::Specification.new do |spec|
  spec.name = "hitechcloud-legaldocs"
  spec.version = HiTechCloudLegaldocs::VERSION
  spec.authors = ["HiTechCloud"]
  spec.summary = "Official Ruby SDK for HiTechCloud Legal Docs"
  spec.description = "Ruby client for HiTechCloud Legal Docs with request signing, retries and typed errors."
  spec.homepage = "https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.0"
  spec.metadata = {
    "source_code_uri" => "https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk",
    "documentation_uri" => "https://developers.hitechcloud.vn/sdk",
    "rubygems_mfa_required" => "true"
  }
  spec.files = Dir["lib/**/*.rb", "README.md"]
  spec.require_paths = ["lib"]
end
