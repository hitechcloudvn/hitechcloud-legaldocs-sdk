//! Example: credentials come from `HITECHCLOUD_LEGALDOCS_KEY`.
//! Run with `cargo run --example basic`.

use hitechcloud_legaldocs::{Client, Options};

#[tokio::main(flavor = "current_thread")]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let client = Client::new(Options::default())?;
    let result = client.documents().list_documents().await?;
    println!("{result}");
    Ok(())
}
