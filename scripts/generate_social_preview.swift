#!/usr/bin/env swift

import AppKit
import Foundation

private func fail(_ message: String) -> Never {
    FileHandle.standardError.write(Data(("error: \(message)\n").utf8))
    exit(1)
}

private func drawText(
    _ text: String,
    in rect: CGRect,
    size: CGFloat,
    weight: NSFont.Weight,
    color: NSColor,
    lineSpacing: CGFloat = 0
) {
    let paragraph = NSMutableParagraphStyle()
    paragraph.lineSpacing = lineSpacing
    let attributes: [NSAttributedString.Key: Any] = [
        .font: NSFont.systemFont(ofSize: size, weight: weight),
        .foregroundColor: color,
        .paragraphStyle: paragraph,
    ]
    NSAttributedString(string: text, attributes: attributes).draw(in: rect)
}

let arguments = Array(CommandLine.arguments.dropFirst())
guard arguments.count == 3 else {
    fail(
        "usage: swift generate_social_preview.swift " +
        "<screenshot.png> <app-icon.png> <output.png>"
    )
}

guard
    let screenshot = NSImage(contentsOfFile: arguments[0]),
    let icon = NSImage(contentsOfFile: arguments[1])
else {
    fail("Cannot load the screenshot or app icon")
}

let canvasSize = NSSize(width: 1200, height: 630)
let image = NSImage(size: canvasSize)
image.lockFocus()

let bounds = CGRect(origin: .zero, size: canvasSize)
NSGradient(colors: [
    NSColor(srgbRed: 0.018, green: 0.030, blue: 0.052, alpha: 1),
    NSColor(srgbRed: 0.035, green: 0.075, blue: 0.115, alpha: 1),
])?.draw(in: bounds, angle: 12)

let glow = NSBezierPath(
    ovalIn: CGRect(x: 760, y: 285, width: 570, height: 570)
)
NSColor(srgbRed: 0.22, green: 0.94, blue: 0.92, alpha: 0.10).setFill()
glow.fill()

icon.draw(
    in: CGRect(x: 70, y: 516, width: 74, height: 74),
    from: .zero,
    operation: .sourceOver,
    fraction: 1
)
drawText(
    "HIFI X DAC BENCH",
    in: CGRect(x: 162, y: 548, width: 420, height: 34),
    size: 24,
    weight: .semibold,
    color: NSColor(srgbRed: 0.93, green: 0.96, blue: 1, alpha: 1)
)
drawText(
    "FREE PREVIEW  ·  macOS 14+",
    in: CGRect(x: 162, y: 524, width: 420, height: 26),
    size: 14,
    weight: .medium,
    color: NSColor(srgbRed: 0.42, green: 0.88, blue: 0.72, alpha: 1)
)

drawText(
    "USB DAC CHECKUP\nON macOS",
    in: CGRect(x: 70, y: 320, width: 480, height: 172),
    size: 54,
    weight: .bold,
    color: NSColor(srgbRed: 0.96, green: 0.98, blue: 1, alpha: 1),
    lineSpacing: 2
)
drawText(
    "Digital-path clarity.\nHonest measurement limits.",
    in: CGRect(x: 72, y: 222, width: 470, height: 82),
    size: 24,
    weight: .regular,
    color: NSColor(srgbRed: 0.65, green: 0.73, blue: 0.82, alpha: 1),
    lineSpacing: 5
)

let pill = NSBezierPath(
    roundedRect: CGRect(x: 72, y: 156, width: 280, height: 42),
    xRadius: 21,
    yRadius: 21
)
NSColor(srgbRed: 0.20, green: 0.78, blue: 0.70, alpha: 0.14).setFill()
pill.fill()
drawText(
    "SEVEN-AXIS QUICK CHECK",
    in: CGRect(x: 92, y: 168, width: 240, height: 22),
    size: 14,
    weight: .semibold,
    color: NSColor(srgbRed: 0.44, green: 0.90, blue: 0.74, alpha: 1)
)

let panel = CGRect(x: 625, y: 82, width: 520, height: 466)
let panelPath = NSBezierPath(roundedRect: panel, xRadius: 24, yRadius: 24)
NSColor(srgbRed: 0.03, green: 0.05, blue: 0.08, alpha: 0.96).setFill()
panelPath.fill()
NSColor(srgbRed: 0.35, green: 0.48, blue: 0.62, alpha: 0.45).setStroke()
panelPath.lineWidth = 2
panelPath.stroke()

NSGraphicsContext.saveGraphicsState()
let imageClip = NSBezierPath(
    roundedRect: panel.insetBy(dx: 10, dy: 10),
    xRadius: 18,
    yRadius: 18
)
imageClip.addClip()
screenshot.draw(
    in: panel.insetBy(dx: 10, dy: 10),
    from: .zero,
    operation: .sourceOver,
    fraction: 1
)
NSGraphicsContext.restoreGraphicsState()
image.unlockFocus()

guard
    let tiff = image.tiffRepresentation,
    let bitmap = NSBitmapImageRep(data: tiff),
    let png = bitmap.representation(using: .png, properties: [:])
else {
    fail("Cannot encode the social preview")
}

do {
    try png.write(to: URL(fileURLWithPath: arguments[2]))
    print("Wrote social preview: \(arguments[2])")
} catch {
    fail("Cannot write social preview: \(error.localizedDescription)")
}
