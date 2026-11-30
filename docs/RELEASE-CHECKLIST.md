# Release checklist

Use this checklist for every public artifact.

## Build

- [ ] Version and build number are incremented together.
- [ ] `CFBundleShortVersionString`, in-app version, report version, and release
      tag agree.
- [ ] The archive name identifies `arm64` unless a verified Universal build is
      used.
- [ ] Free packaging excludes the CLI, Pro binary, source code, private profile
      files, and credentials.
- [ ] A clean Mac launch test succeeds.
- [ ] Device scan, one quick check, PNG export, language switching, and edition
      gating are verified.

## Distribution

- [ ] Code signature is verified with `codesign --verify --deep --strict`.
- [ ] Apple notarization and stapling are completed when credentials are
      available.
- [ ] The ZIP is created from the final app bundle.
- [ ] SHA-256 is generated and rechecked after upload.
- [ ] The release is marked **Pre-release** until the public preview is stable.
- [ ] The release notes match `docs/releases/`.

## Privacy and marketing

- [ ] Every public screenshot is processed by `scripts/redact_screenshots.swift`.
- [ ] A second OCR pass reports zero serial-number leaks.
- [ ] A human visual review finds no serial, UID, path, email, license, or order
      data.
- [ ] Chinese screenshots appear only in Chinese content and English
      screenshots only in English content.
- [ ] Result overview and report-card images show the current Free Edition.
- [ ] The social preview uses a reviewed screenshot.

## GitHub

- [ ] Confirm the repository is `kewellxing/hifi-x-dac-bench`.
- [ ] Confirm source history and secrets are not present.
- [ ] Enable private vulnerability reporting.
- [ ] Upload ZIP and checksum as release assets.
- [ ] Verify download links while signed out.
- [ ] Do not merge this repository into `hifi-x-player`.

