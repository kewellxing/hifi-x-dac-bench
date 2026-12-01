# Changelog

All notable public releases of HIFI X DAC Bench are documented here.
Application source code remains private.

## [3.6.1] - 2026-12-01

### Added

- Built-in 100% offline Ed25519 Pro license activation (`License & Pro Activation` sheet, machine code copy, macOS Keychain storage under `com.mackewell.hifidacbench.license`).
- Single unified macOS app bundle (`HIFI X DAC Bench.app`, `com.mackewell.hifidacbench`): starts as Free Edition and unlocks all Pro capabilities in-place upon activation (one-time US$6.99 / ¥49 at `https://www.hifixplayer.com/dac-bench`).
- Automatic removal of the `FREE EDITION` PNG report watermark once Pro is activated.

## [3.6.0] - Free Preview

### Added

- Public Free Edition with a fixed five-second quick check.
- Centralized Free/Pro capability gating.
- Seven-axis digital-transport grades and plain-language verdict cards.
- Device identity for manufacturer, product, VID:PID, firmware, serial, and
  match confidence.
- Two fixed profile comparisons in the Free Edition.
- Basic USB topology check.
- Free PNG report with a visible `FREE EDITION` marker.
- Independent Simplified Chinese and English user-facing content.
- Metric explanations that distinguish local measurements, reference data,
  external-ADC requirements, and items that require listening.
- Critical warnings remain visible regardless of edition.

### Changed

- The Free Preview package excludes the `dac-bench` CLI so edition limits
  cannot be bypassed through a secondary interface.
- Digital-path results are presented separately from analog audio quality.

### Known limitations

- Apple Silicon (`arm64`) only.
- macOS 14.0 or later.
- Ad-hoc signed; Apple notarization is pending.
- No external-ADC measurement workflow.
- Pro purchasing and license delivery are not yet available.

## Earlier private development

Versions 3.2.0 through 3.5.1 introduced consumer verdict cards, transparent
reference scales, five-stage rate-switch recovery attribution, expanded
identity handling, and ten reviewed architecture reference profiles. These
builds were internal or private previews and were not public GitHub releases.

