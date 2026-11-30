# Privacy Policy

Last updated: December 1, 2026

This policy applies to the HIFI X DAC Bench Free Preview distributed through
this repository.

## Summary

HIFI X DAC Bench is designed as a local diagnostic utility. The Free Edition
does not require an account, contains no advertising SDK, and does not upload
test results, audio, device serial numbers, or usage analytics to HIFI X
Player servers.

## Information read on your Mac

To identify and test an audio device, the app reads information supplied by
macOS, Core Audio, and IOKit, including:

- Audio-device name, manufacturer, transport, and unique Core Audio UID
- USB vendor and product identifiers
- USB product string, firmware version, and serial number
- Supported sample rates, physical stream formats, channel counts, and volume
  capabilities
- Audio timing, callback, buffer, Hog Mode, and device-recovery observations
- Mac model, macOS version, CPU architecture, and test timestamp

This information is used locally to produce device identity, measurements,
warnings, grades, and reports.

## Storage

The app stores limited preferences in macOS `UserDefaults`. A device identity
key may be retained so a user's manual model confirmation can be associated
with the same device later. HIFI X DAC Bench does not create a user account or
an online device profile.

PNG, Markdown, and JSON files are created only when the user explicitly
requests an export and chooses a save location. Exported Markdown and JSON
reports can contain device metadata, including a USB serial number if one is
reported by the device. Review an export before sharing it publicly.

## Network access

The Free Edition does not contact HIFI X Player servers, analytics providers,
advertising networks, or cloud-storage services. Reference-profile source
links may be displayed in the interface, but opening one leaves the app and
uses the user's browser.

Future Pro activation or online services, if introduced, will require an
updated privacy notice before release.

## Diagnostics and support

When contacting support, send only the information needed to reproduce the
problem. Remove or obscure:

- USB serial numbers
- Core Audio UIDs
- License keys or order identifiers
- Unrelated device names
- Personal file paths

## Children

HIFI X DAC Bench is a general-purpose audio diagnostic tool and is not
directed at children.

## Changes

Material privacy changes will be documented in this repository and in the
application release notes.

## Contact

Privacy questions:
[support@hifixplayer.com](mailto:support@hifixplayer.com)

