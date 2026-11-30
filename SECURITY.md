# Security Policy

## Official downloads

Official HIFI X DAC Bench builds are distributed only through:

- This repository's **GitHub Releases** page
- [https://www.hifixplayer.com/](https://www.hifixplayer.com/)

Every release must include a SHA-256 checksum. Verify it before opening an
archive:

```bash
shasum -a 256 HIFI-X-DAC-Bench-3.6.0-free-preview.1-arm64.zip
```

Do not install a build from a file locker, reposting site, messaging app, or
third-party download mirror.

## Reporting a vulnerability

Please report security or privacy issues privately:

1. Open this repository's **Security** tab.
2. Select **Advisories**.
3. Choose **Report a vulnerability**.

If private advisories are unavailable, email
[support@hifixplayer.com](mailto:support@hifixplayer.com) with the subject
`HIFI X DAC Bench security report`.

Include the app version, macOS version, reproduction steps, and the smallest
useful diagnostic detail. Do not attach credentials, private keys, order
records, or a full raw report containing device identifiers.

## Scope

Security reports are especially useful for:

- Unintended network access
- Unsafe audio-device configuration changes
- Failure to restore volume, mute, Hog Mode, or sample rate after a test
- Path traversal or unsafe handling of imported profile files
- License or edition-gate bypass
- Exposure of serial numbers or other private device metadata
- Tampering with release artifacts or update delivery

## Public issues

Use GitHub Issues for ordinary crashes, UI bugs, and compatibility results.
Never post license keys, secrets, customer data, or an unredacted device serial
number in a public issue.

