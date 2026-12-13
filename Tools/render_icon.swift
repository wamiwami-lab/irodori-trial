import AppKit

// Renders the IrodoriTrial icon (1024x1024 PNG): dark background with gold
// waveform bars. Run on the macOS build runner before XcodeGen generates
// the project:
//   swift Tools/render_icon.swift
// The PNG is a build artifact and is intentionally not committed (the
// GitHub connector used to publish this trial cannot push binary files).

let size = 1024
let out = CommandLine.arguments.count > 1
    ? CommandLine.arguments[1]
    : "Sources/IrodoriTrial/Assets.xcassets/AppIcon-iOS.appiconset/Icon-1024.png"

guard let rep = NSBitmapImageRep(
        bitmapDataPlanes: nil, pixelsWide: size, pixelsHigh: size,
        bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true,
        isPlanar: false, colorSpaceName: .deviceRGB,
        bytesPerRow: 0, bitsPerPixel: 0),
      let ctx = NSGraphicsContext(bitmapImageRep: rep) else {
    FileHandle.standardError.write("failed to create bitmap context\n".data(using: .utf8)!)
    exit(1)
}
NSGraphicsContext.saveGraphicsState()
NSGraphicsContext.current = ctx

let bounds = NSRect(x: 0, y: 0, width: size, height: size)
let gradient = NSGradient(colors: [
    NSColor(calibratedRed: 0.10, green: 0.12, blue: 0.20, alpha: 1),
    NSColor(calibratedRed: 0.03, green: 0.04, blue: 0.08, alpha: 1),
])
gradient?.draw(in: bounds, angle: -90)

let gold = NSColor(calibratedRed: 0.98, green: 0.72, blue: 0.25, alpha: 1)
gold.setFill()
let heights: [CGFloat] = [180, 320, 520, 720, 520, 320, 180]
let barWidth: CGFloat = 72
let gap: CGFloat = 48
let totalWidth = barWidth * CGFloat(heights.count) + gap * CGFloat(heights.count - 1)
var x = (CGFloat(size) - totalWidth) / 2
for height in heights {
    let rect = NSRect(x: x, y: (CGFloat(size) - height) / 2, width: barWidth, height: height)
    NSBezierPath(roundedRect: rect, xRadius: barWidth / 2, yRadius: barWidth / 2).fill()
    x += barWidth + gap
}

NSGraphicsContext.restoreGraphicsState()
guard let png = rep.representation(using: .png, properties: [:]) else {
    FileHandle.standardError.write("failed to encode png\n".data(using: .utf8)!)
    exit(1)
}
try png.write(to: URL(fileURLWithPath: out))
print("wrote \(out)")
