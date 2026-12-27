# frozen_string_literal: true

# Credentials come from HITECHCLOUD_LEGALDOCS_KEY.
# Run: ruby -Ilib examples/basic.rb

require "hitechcloud/legaldocs"

client = HiTechCloudLegaldocs::Client.new
begin
  puts client.documents.list_documents.inspect
rescue HiTechCloudLegaldocs::Error => e
  warn "#{e.class}: #{e.message}"
end
