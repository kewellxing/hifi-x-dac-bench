<p align="center">
  <img src="assets/app-icon.png" alt="HIFI X DAC Bench app icon" width="112" height="112">
</p>

<h1 align="center">HIFI X DAC Bench</h1>

<p align="center">
  <strong>A plain-language USB DAC checkup for macOS</strong><br>
  Digital transport · Device identity · Rate switching · Stability · Compatibility
</p>

<p align="center">
  <a href="https://www.hifixplayer.com/dac-bench"><img src="https://img.shields.io/badge/Website-hifixplayer.com/dac--bench-d4a259?style=for-the-badge" alt="Official website"></a>
  <a href="https://github.com/kewellxing/hifi-x-dac-bench/releases/download/v3.6.1/HIFI-X-DAC-Bench-3.6.1-arm64.zip"><img src="https://img.shields.io/badge/Download-v3.6.1_macOS_arm64-35c48c?style=for-the-badge" alt="Download HIFI X DAC Bench v3.6.1 for macOS arm64"></a>
  <a href="https://github.com/kewellxing/hifi-x-dac-bench/releases/download/v3.6.1/HIFI-X-DAC-Bench-3.6.1-arm64.sha256"><img src="https://img.shields.io/badge/SHA--256-Verify-d4a259?style=for-the-badge" alt="Verify SHA-256 checksum"></a>
  <img src="https://img.shields.io/badge/macOS-14.0%2B_(Apple_Silicon)-1f2428?style=for-the-badge&logo=apple&logoColor=white" alt="macOS 14+ Apple Silicon">
  <a href="https://www.hifixplayer.com/buy.html?product=dac-bench"><img src="https://img.shields.io/badge/Pro-US%246.99_%2F_%C2%A549-e5b567?style=for-the-badge" alt="Upgrade to Pro"></a>
</p>

<p align="center">
  <strong>English</strong> · <a href="README.zh-CN.md">简体中文</a> · <a href="CHANGELOG.md">Changelog</a> · <a href="docs/FREE-VS-PRO.md">Free vs Pro</a>
</p>

---

<p align="center">
  <img src="assets/screenshots/02-overview-en.png" alt="HIFI X DAC Bench digital transport result on macOS" width="100%">
</p>

> **About this repository:** HIFI X DAC Bench is commercial, closed-source
> macOS software. This official public repository hosts verified GitHub
> Releases, checksums, user-facing documentation, screenshots, and community
> issue reporting. The application source code and Pro distribution files are
> not published here.

## What it answers

HIFI X DAC Bench checks the path between a Mac and a USB DAC. It gives a
direct conclusion about what worked, what limited the result, when to be
careful, and how confident the user should be.

It is designed for questions such as:

- Does this DAC switch sample rates cleanly on macOS?
- Can it recover after a rate change without a long silent gap?
- Can macOS obtain exclusive access and restore the device safely?
- Does the USB path remain stable under high-rate and host-load conditions?
- Is the DAC being identified as the correct model, or only as an unknown device?
- Which warnings matter before trusting a playback or review session?

Every technical term and measurement is explained in the app in plain
Chinese or English. Chinese and English content are authored independently.

## Free Edition & Pro Unlock

The current public build is **HIFI X DAC Bench 3.6.1** (Free Edition out of the box, with built-in 100% offline Ed25519 Pro license activation — **US$6.99 / ¥49 one-time** at [hifixplayer.com/dac-bench](https://www.hifixplayer.com/dac-bench)).

| Capability | Free |
| --- | :---: |
| USB DAC scan, manufacturer/product identity, VID:PID, firmware and serial display | Yes |
| Fixed five-second quick check | Yes |
| Seven-axis digital-path grades and core KPI values | Yes |
| Plain-language verdict, strengths, limitations and confidence | Yes |
| Metric guide and measurement-boundary explanations | Yes |
| Two fixed reference comparisons | Yes |
| Basic USB topology check | Yes |
| Basic PNG report with `FREE EDITION` marking | Yes |
| All critical warnings and safety failures | Yes |
| Complete Chinese and English experience | Yes |

See [Free vs Pro](docs/FREE-VS-PRO.md) for the planned edition boundary.

## What the result means

The headline grade describes **the macOS-to-DAC digital path on the tested
Mac, USB port, cable, and connection topology**. It does not describe the
DAC's complete analog sound quality.

Without an external high-performance ADC or laboratory equipment, HIFI X DAC
Bench does not claim to measure SINAD, THD+N, analog frequency response,
output impedance, headphone-drive capability, noise floor, or subjective
sound. Those items are clearly marked as **not measured** rather than
estimated.

> A digital-transport grade is not an analog audio score.

## Download and installation

**Direct download:** [HIFI X DAC Bench 3.6.1 for macOS arm64](https://github.com/kewellxing/hifi-x-dac-bench/releases/download/v3.6.1/HIFI-X-DAC-Bench-3.6.1-arm64.zip)

### Requirements

- macOS 14.0 or later
- Apple Silicon Mac (`arm64`)
- A standard USB Audio Class device for hardware testing

### Install

1. Download the
   [macOS arm64 ZIP](https://github.com/kewellxing/hifi-x-dac-bench/releases/download/v3.6.1/HIFI-X-DAC-Bench-3.6.1-arm64.zip).
   Do not download the automatically generated **Source code** archives.
2. Verify the published SHA-256 checksum before opening it.
3. Move `HIFI X DAC Bench.app` to `Applications`.
4. On first launch, use **System Settings → Privacy & Security → Open Anyway**
   if Gatekeeper blocks the current ad-hoc signed build.
5. Optional: click **Activate Pro** in the top bar to unlock Pro features with
   an offline license purchased at [hifixplayer.com/dac-bench](https://www.hifixplayer.com/dac-bench).

This preview is not yet Apple-notarized. Never disable Gatekeeper globally,
and only run a build downloaded from the official GitHub Release or
[hifixplayer.com](https://www.hifixplayer.com/).

## Screenshots and privacy

All public screenshots are reviewed copies. USB serial numbers and other
device-identifying metadata are removed before publication. Original
marketing captures are not committed to this repository.

The reusable OCR redaction workflow is documented in
[docs/SCREENSHOTS.md](docs/SCREENSHOTS.md).

![HIFI X DAC Bench Free Preview](assets/social-preview.png)

## Support and feedback

- **Bug reports:** [Open an issue](https://github.com/kewellxing/hifi-x-dac-bench/issues/new?template=bug-report.yml)
- **DAC compatibility reports:** [Share a result](https://github.com/kewellxing/hifi-x-dac-bench/issues/new?template=dac-compatibility.yml)
- **Feature requests:** [Suggest an improvement](https://github.com/kewellxing/hifi-x-dac-bench/issues/new?template=feature-request.yml)
- **Security or privacy:** Follow [SECURITY.md](SECURITY.md)
- **Official website:** [hifixplayer.com](https://www.hifixplayer.com/)

Do not publish license keys, order information, private serial numbers, or
unredacted diagnostic screenshots in a GitHub issue.

## Privacy

HIFI X DAC Bench is a local diagnostic utility. The Free Edition has no
account requirement, advertising SDK, telemetry, or cloud upload workflow.
Read [PRIVACY.md](PRIVACY.md) for the exact scope.

---

<p align="center">
  <sub>© 2026 HIFI X Player. All rights reserved. Digital-path results are
  reported separately from analog audio claims.</sub>
</p>

