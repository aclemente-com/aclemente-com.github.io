// Facebook post image (1080 x 1350, 4:5 portrait): both games side by side.
import AppKit

let dev = "/Users/aclemente/Developer/"
let out = CommandLine.arguments[1]
// Optional second argument: the headline (default "Two cozy puzzle games").
let headline = CommandLine.arguments.count > 2 ? CommandLine.arguments[2] : "Two cozy puzzle games"
let games: [(name: String, shot: String, icon: String)] = [
    ("Harbor Hoist", dev + "Harbor Hoist/AppStore/screenshots/01.png", dev + "aclemente-com/harborhoist/icon.png"),
    ("Gravel Haulers", dev + "GravelHaulers/AppStore/screenshots/01.png", dev + "aclemente-com/gravelhaulers/icon.png"),
]

let W: CGFloat = 1080, H: CGFloat = 1350
let ink = NSColor(srgbRed: 0x3A / 255, green: 0x41 / 255, blue: 0x50 / 255, alpha: 1)
let soft = NSColor(srgbRed: 0x6B / 255, green: 0x71 / 255, blue: 0x80 / 255, alpha: 1)
let orange = NSColor(srgbRed: 0xE0 / 255, green: 0x78 / 255, blue: 0x2B / 255, alpha: 1)

func roundedFont(_ size: CGFloat, _ weight: NSFont.Weight) -> NSFont {
    let base = NSFont.systemFont(ofSize: size, weight: weight)
    if let d = base.fontDescriptor.withDesign(.rounded) { return NSFont(descriptor: d, size: size) ?? base }
    return base
}
func centered(_ s: String, _ font: NSFont, _ color: NSColor, y: CGFloat) {
    let t = NSAttributedString(string: s, attributes: [.font: font, .foregroundColor: color])
    let w = t.size().width
    t.draw(at: NSPoint(x: (W - w) / 2, y: y))
}

let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: Int(W), pixelsHigh: Int(H), bitsPerSample: 8,
                           samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB,
                           bytesPerRow: 0, bitsPerPixel: 0)!
NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
NSGraphicsContext.current!.imageInterpolation = .high
let ctx = NSGraphicsContext.current!.cgContext

// Background: the same warm cream-to-peach as the App Store screenshots.
let gradient = CGGradient(colorsSpace: CGColorSpace(name: CGColorSpace.sRGB),
                          colors: [CGColor(srgbRed: 1, green: 0.973, blue: 0.925, alpha: 1),
                                   CGColor(srgbRed: 0.99, green: 0.86, blue: 0.72, alpha: 1)] as CFArray,
                          locations: [0, 1])!
ctx.drawLinearGradient(gradient, start: CGPoint(x: 0, y: H), end: CGPoint(x: 0, y: 0), options: [])

// Headline and subline.
centered(headline, roundedFont(74, .black), ink, y: H - 140)
centered("Free on the App Store", roundedFont(38, .semibold), soft, y: H - 200)
orange.setFill()
NSBezierPath(roundedRect: NSRect(x: W / 2 - 55, y: H - 232, width: 110, height: 12), xRadius: 6, yRadius: 6).fill()

// The two screenshots, rounded, with a soft shadow, each with its icon and name below.
let crop: CGFloat = 0.935  // keep the bottom 93.5%: drops the status bar and camera cutout
let ph: CGFloat = 820, pw = ph * 1320 / (2868 * crop), gap: CGFloat = 80
let left = (W - (pw * 2 + gap)) / 2, py: CGFloat = 210
for (i, g) in games.enumerated() {
    let frame = NSRect(x: left + CGFloat(i) * (pw + gap), y: py, width: pw, height: ph)
    let clip = NSBezierPath(roundedRect: frame, xRadius: 40, yRadius: 40)
    ctx.saveGState()
    ctx.setShadow(offset: CGSize(width: 0, height: -12), blur: 34,
                  color: NSColor(srgbRed: 0.42, green: 0.31, blue: 0.18, alpha: 0.35).cgColor)
    NSColor.white.setFill(); clip.fill()
    ctx.restoreGState()
    ctx.saveGState(); clip.addClip()
    NSImage(contentsOfFile: g.shot)!.draw(in: frame, from: NSRect(x: 0, y: 0, width: 1320, height: 2868 * crop),
                                          operation: .sourceOver, fraction: 1)
    ctx.restoreGState()
    NSColor(srgbRed: 1, green: 1, blue: 1, alpha: 0.9).setStroke()
    clip.lineWidth = 6; clip.stroke()

    // Icon + name, centered under the phone.
    let name = NSAttributedString(string: g.name, attributes: [.font: roundedFont(36, .heavy), .foregroundColor: ink])
    let iconSize: CGFloat = 64, space: CGFloat = 14
    let groupW = iconSize + space + name.size().width
    let gx = frame.midX - groupW / 2, gy: CGFloat = 110
    let iconRect = NSRect(x: gx, y: gy, width: iconSize, height: iconSize)
    ctx.saveGState()
    NSBezierPath(roundedRect: iconRect, xRadius: 15, yRadius: 15).addClip()
    NSImage(contentsOfFile: g.icon)!.draw(in: iconRect)
    ctx.restoreGState()
    name.draw(at: NSPoint(x: gx + iconSize + space, y: gy + (iconSize - name.size().height) / 2))
}

centered("aclemente.com", roundedFont(32, .bold), orange, y: 42)

try! rep.representation(using: .jpeg, properties: [.compressionFactor: 0.9])!.write(to: URL(fileURLWithPath: out))
print("wrote", out)
