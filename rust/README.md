# hitechcloud-legaldocs (Rust)

Official Rust SDK for HiTechCloud Legal Docs. Async (Tokio + reqwest with rustls); enable the `blocking` feature for `BlockingClient`.

```toml
[dependencies]
hitechcloud-legaldocs = { git = "https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk" }
tokio = { version = "1", features = ["macros", "rt-multi-thread"] }
```

```rust
use hitechcloud_legaldocs::{Client, Options};

# async fn run() -> Result<(), hitechcloud_legaldocs::Error> {
let client = Client::new(Options::default())?; // reads HITECHCLOUD_LEGALDOCS_URL, HITECHCLOUD_LEGALDOCS_KEY
# Ok(()) }
```

See the repository README and https://developers.hitechcloud.vn/sdk.
