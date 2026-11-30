# Screenshot privacy workflow

Marketing screenshots can expose a USB serial number, Core Audio UID, local
device names, or customer-specific metadata. Only redacted copies belong in
this public repository.

## Rules

- Keep original captures outside the repository.
- Process every selected PNG with the OCR redaction script.
- Run OCR again after redaction and require zero detected serial-number leaks.
- Use Chinese screenshots only on Chinese pages and English screenshots only
  on English pages.
- Review the final image visually before committing it.

## Redact the selected screenshot set

From the directory containing the application project:

```bash
swift github-release-repo/scripts/redact_screenshots.swift \
  marketing/screenshots \
  github-release-repo/assets/screenshots
```

The command writes reviewed candidates into the output directory. By default,
only the curated marketing screenshot names are processed. Pass explicit PNG
paths after the two directories to process a different set.

Example for one file:

```bash
swift github-release-repo/scripts/redact_screenshots.swift \
  marketing/screenshots \
  github-release-repo/assets/screenshots \
  marketing/screenshots/01-result-overview-zh.png
```

Generate the repository social-preview image from a reviewed English capture:

```bash
swift github-release-repo/scripts/generate_social_preview.swift \
  github-release-repo/assets/screenshots/07-comparison-en.png \
  github-release-repo/assets/app-icon.png \
  github-release-repo/assets/social-preview.png
```

The script uses Apple's Vision framework with Simplified Chinese and English
OCR. If any serial-number clue is found, it masks the complete metadata line
with a clean privacy block and performs a second OCR pass. It exits with a
non-zero status if a serial-number pattern remains.

## Curated public set

| File | Language | Purpose |
| --- | --- | --- |
| `01-result-overview-zh.png` | 中文 | Result overview |
| `02-overview-en.png` | English | Result overview |
| `03-comparison-zh.png` | 中文 | Architecture comparison |
| `07-comparison-en.png` | English | Architecture comparison |
| `04-diagnostics-zh.png` | 中文 | Troubleshooting |
| `04-diagnostics-en.png` | English | Troubleshooting |
| `05-metric-guide-zh.png` | 中文 | Metric guide |
| `05-metric-guide-en.png` | English | Metric guide |
| `06-stability-listening-zh.png` | 中文 | Stability and guided listening |
| `06-stability-listening-en.png` | English | Stability and guided listening |
| `08-report-card-zh.png` | 中文 | Share card |
| `09-report-card-en.png` | English | Share card |

The comparison, troubleshooting, metric-guide, and stability captures were
regenerated from the current `V3.6 FREE` application. The result overview and
report cards come from the redacted legacy marketing set because the DAC was
occupied by another Hog Mode application during repository preparation.
Replace those four legacy captures with a fresh Free Edition result after the
next clean measurement before publishing the first GitHub Release.

## Manual review checklist

- No readable serial number or device UID
- No license key, order number, client name, email address, or private path
- No unrelated visible desktop content
- Language matches the page using the image
- Version or edition labels do not contradict the current release
- Any example measurements are labelled as illustrative where needed

