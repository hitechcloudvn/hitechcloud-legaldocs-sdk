# hitechcloud-legaldocs (Ruby)

Official Ruby SDK for HiTechCloud Legal Docs. Ruby 3.0+, standard library only.

```ruby
# Gemfile
gem "hitechcloud-legaldocs", git: "https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk", glob: "ruby/*.gemspec"
```

```ruby
require "hitechcloud/legaldocs"

client = HiTechCloudLegaldocs::Client.new # reads HITECHCLOUD_LEGALDOCS_URL, HITECHCLOUD_LEGALDOCS_KEY
```

Errors inherit from `HiTechCloudLegaldocs::Error` (`APIError` subclasses carry `status`, `code`, `body`, `retry_after`).
See the repository README and https://developers.hitechcloud.vn/sdk.
