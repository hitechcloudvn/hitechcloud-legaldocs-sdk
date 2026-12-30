<p align="center"><img src="images/banner-en.png" alt="HiTechCloud Legal Docs SDK"></p>

# HiTechCloud Legal Docs SDK: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

Show the current terms and keep a verifiable receipt when a user accepts them.

Download: [PowerPoint](hitechcloud-legaldocs-sdk-en.pptx) · [PDF](hitechcloud-legaldocs-sdk-en.pdf)

## Which version did the user accept?

| Before | With this project |
| --- | --- |
| A checkbox stores true and nothing else | Each acceptance records the document version and returns a receipt |
| Nobody knows who still has to accept the new terms | getSubjectStatus tells you for one user |
| Request code is copied from a wiki page and slowly diverges | A tested client per language, all generated from the same manifest |
| A 429 answer stops the whole script | The client waits for Retry-After and tries again, up to 3 times |

## Three calls, one record

<img src="images/features-en.png" alt="List documents; Record acceptance; Receipt; Status per user; Server and mobile languages; Careful retries">

## At sign-up

<img src="images/flow-en.png" alt="Load documents → Show them → Record → Keep the receipt">

## Inside this repository

| Part | What it does |
| --- | --- |
| 11 language folders | Client source, README, example and unit tests for each language |
| sdk-manifest.json | The API description that all clients are generated from: 3 endpoints |
| Endpoint groups: 2 | documents, acceptances |
| hitechcloud-legaldocs-laravel | Separate Laravel package built on the PHP client |
| GitHub releases | Built packages, checksums and the changelog of each version |

## Set up and make the first call

1. Create an API key at legaldocs.hitechcloud.vn
2. Install the package for your language, see the Install table
3. Set the environment variables shown below
4. Run the example in the examples folder of your language

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/legaldocs-sdk
cargo add hitechcloud-legaldocs

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-legaldocs-sdk
pip install "git+https://$REPO@v0.2.1#subdirectory=python"
go get $REPO/go@v0.2.1

export HITECHCLOUD_LEGALDOCS_KEY=...
```

## Know this first

- **Server side only.** The key is shown once and must not reach a browser; an account holds up to 5 keys
- **A record, not legal advice.** The service stores acceptances; the wording of the documents is up to you
- **Not on every registry yet.** PHP and Rust are on public registries; npm, PyPI, Maven, NuGet, RubyGems and pub.dev install from the release

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](hitechcloud-legaldocs-sdk-en.pdf)
