#!/usr/bin/env swift

import Foundation
import ImageIO
import Vision

private let curatedFiles = [
    "01-result-overview-zh.png",
    "02-overview-en.png",
    "03-comparison-zh.png",
    "07-comparison-en.png",
    "04-diagnostics-zh.png",
    "04-diagnostics-en.png",
    "05-metric-guide-zh.png",
    "05-metric-guide-en.png",
    "06-stability-listening-zh.png",
    "06-stability-listening-en.png",
    "08-report-card-zh.png",
    "09-report-card-en.png",
]

private let privacyPattern =
    #"(?i)(?:^|[\s·|])(?:SN|S/N|Serial(?:\s+Number)?|序列号)\s*[:：]?\s*[A-Z0-9][A-Z0-9._-]{3,}"#

private let serialLikePattern =
    #"(?i)(?:\bFW\b|\bSN\b|Serial(?:\s+Number)?|序列号)[^\n]{0,24}?\b([A-Z0-9]{4,}(?:[-._][A-Z0-9]{3,})+)\b"#

private struct OCRLine {
    let text: String
    let box: CGRect
}

private func fail(_ message: String) -> Never {
    FileHandle.standardError.write(Data(("error: \(message)\n").utf8))
    exit(1)
}

private func loadCGImage(_ url: URL) -> CGImage {
    guard
        let source = CGImageSourceCreateWithURL(url as CFURL, nil),
        let image = CGImageSourceCreateImageAtIndex(source, 0, nil)
    else {
        fail("Cannot decode image: \(url.path)")
    }
    return image
}

private func recognize(_ image: CGImage) throws -> [OCRLine] {
    var lines: [OCRLine] = []

    for languageCorrection in [true, false] {
        let request = VNRecognizeTextRequest()
        request.recognitionLevel = .accurate
        request.usesLanguageCorrection = languageCorrection
        request.recognitionLanguages = ["zh-Hans", "en-US"]
        request.customWords = ["SN", "Serial", "Serial Number", "序列号"]
        request.minimumTextHeight = 0.004

        let handler = VNImageRequestHandler(cgImage: image, options: [:])
        try handler.perform([request])

        lines.append(contentsOf: (request.results ?? []).compactMap { observation in
            guard let candidate = observation.topCandidates(1).first else {
                return nil
            }
            return OCRLine(text: candidate.string, box: observation.boundingBox)
        })
    }

    return lines
}

private func allSensitiveRanges(in text: String) -> [NSRange] {
    var ranges = privacyMatches(in: text)
    if let regex = try? NSRegularExpression(pattern: serialLikePattern) {
        let fullRange = NSRange(location: 0, length: text.utf16.count)
        for match in regex.matches(in: text, range: fullRange) where match.numberOfRanges > 1 {
            ranges.append(match.range(at: 1))
        }
    }

    // Vision may return the same line from both recognition passes. Duplicate
    // masks are harmless, so retain them rather than relying on NSRange hashing.
    return ranges
}

private func privacyMatches(in text: String) -> [NSRange] {
    guard let regex = try? NSRegularExpression(pattern: privacyPattern) else {
        fail("Invalid privacy regular expression")
    }
    let range = NSRange(location: 0, length: text.utf16.count)
    return regex.matches(in: text, range: range).map(\.range)
}

private func redactionRects(
    for lines: [OCRLine],
    imageWidth: Int,
    imageHeight: Int
) -> [CGRect] {
    let width = CGFloat(imageWidth)
    let height = CGFloat(imageHeight)
    var rects: [CGRect] = []

    for line in lines {
        guard !allSensitiveRanges(in: line.text).isEmpty else { continue }

        // Mask the complete metadata line. OCR word boundaries are not reliable
        // enough to leave a suffix such as "-J" or a prefix such as "S" visible.
        // Vision uses a lower-left origin. Keep the same coordinate space while
        // drawing into an unflipped bitmap context.
        let padX = max(width * 0.005, 10)
        let padY = max(height * 0.003, 4)
        let x = max(0, line.box.minX * width - padX)
        let y = max(0, line.box.minY * height - padY)
        let right = min(width, line.box.maxX * width + padX)
        let top = min(height, line.box.maxY * height + padY)

        rects.append(
            CGRect(
                x: x,
                y: y,
                width: max(0, right - x),
                height: max(0, top - y)
            )
        )
    }

    return rects
}

private func drawMaskedImage(_ image: CGImage, rects: [CGRect]) -> CGImage {
    let width = image.width
    let height = image.height
    let colorSpace = CGColorSpaceCreateDeviceRGB()
    guard let context = CGContext(
        data: nil,
        width: width,
        height: height,
        bitsPerComponent: 8,
        bytesPerRow: 0,
        space: colorSpace,
        bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
    ) else {
        fail("Cannot create bitmap context")
    }

    context.draw(image, in: CGRect(x: 0, y: 0, width: width, height: height))
    context.setFillColor(CGColor(srgbRed: 0.025, green: 0.035, blue: 0.055, alpha: 1))

    for rect in rects {
        context.fill(rect)
    }

    guard let output = context.makeImage() else {
        fail("Cannot create redacted image")
    }
    return output
}

private func writePNG(_ image: CGImage, to url: URL) throws {
    guard let destination = CGImageDestinationCreateWithURL(
        url as CFURL,
        "public.png" as CFString,
        1,
        nil
    ) else {
        fail("Cannot create PNG destination: \(url.path)")
    }
    CGImageDestinationAddImage(destination, image, nil)
    guard CGImageDestinationFinalize(destination) else {
        fail("Cannot write PNG: \(url.path)")
    }
}

private func process(source: URL, outputDirectory: URL) throws {
    let image = loadCGImage(source)
    let before = try recognize(image)
    let rects = redactionRects(
        for: before,
        imageWidth: image.width,
        imageHeight: image.height
    )

    let redacted = drawMaskedImage(image, rects: rects)
    let output = outputDirectory.appendingPathComponent(source.lastPathComponent)
    try writePNG(redacted, to: output)

    let after = try recognize(redacted)
    let leaks = after.filter { !allSensitiveRanges(in: $0.text).isEmpty }
    guard leaks.isEmpty else {
        let details = leaks.map(\.text).joined(separator: " | ")
        fail("Privacy verification failed for \(source.lastPathComponent): \(details)")
    }

    let beforeHits = before.filter { !allSensitiveRanges(in: $0.text).isEmpty }
    print(
        "\(source.lastPathComponent): OCR lines=\(before.count), " +
        "serial lines=\(beforeHits.count), masks=\(rects.count), remaining leaks=0"
    )
}

private let arguments = Array(CommandLine.arguments.dropFirst())
guard arguments.count >= 2 else {
    fail(
        "usage: swift redact_screenshots.swift <source-directory> " +
        "<output-directory> [explicit-source.png ...]"
    )
}

let sourceDirectory = URL(fileURLWithPath: arguments[0], isDirectory: true)
let outputDirectory = URL(fileURLWithPath: arguments[1], isDirectory: true)

do {
    try FileManager.default.createDirectory(
        at: outputDirectory,
        withIntermediateDirectories: true
    )
} catch {
    fail("Cannot create output directory: \(error.localizedDescription)")
}

let sourceURLs: [URL]
if arguments.count > 2 {
    sourceURLs = arguments.dropFirst(2).map {
        URL(fileURLWithPath: $0)
    }
} else {
    sourceURLs = curatedFiles.map {
        sourceDirectory.appendingPathComponent($0)
    }
}

for source in sourceURLs {
    guard FileManager.default.fileExists(atPath: source.path) else {
        fail("Source screenshot not found: \(source.path)")
    }
    do {
        try process(source: source, outputDirectory: outputDirectory)
    } catch {
        fail("\(source.lastPathComponent): \(error.localizedDescription)")
    }
}

print("Privacy redaction complete: \(sourceURLs.count) file(s)")
