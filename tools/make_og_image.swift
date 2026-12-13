import AppKit

// Usage: make_og <icon.png> <screen.png> <out.jpg>
let args = CommandLine.arguments
let icon = NSImage(contentsOfFile: args[1])!
let screen = NSImage(contentsOfFile: args[2])!
let W = 1200.0, H = 630.0

let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: Int(W), pixelsHigh: Int(H), bitsPerSample: 8,
                           samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB,
                           bytesPerRow: 0, bitsPerPixel: 0)!
NSGraphicsContext.saveGraphicsState()
NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)

func hex(_ v: UInt32) -> NSColor {
    NSColor(srgbRed: CGFloat((v >> 16) & 0xFF) / 255, green: CGFloat((v >> 8) & 0xFF) / 255, blue: CGFloat(v & 0xFF) / 255, alpha: 1)
}
let gradient = NSGradient(colors: [hex(0x5852D5), hex(0x7A55E6), hex(0x8B58EE), hex(0xC2489A)],
                          atLocations: [0, 0.45, 0.7, 1], colorSpace: .sRGB)!
gradient.draw(in: NSRect(x: 0, y: 0, width: W, height: H), angle: -35)

// App icon
let iconRect = NSRect(x: 80, y: H - 80 - 150, width: 150, height: 150)
NSGraphicsContext.saveGraphicsState()
let shadow = NSShadow(); shadow.shadowBlurRadius = 30; shadow.shadowOffset = NSSize(width: 0, height: -12)
shadow.shadowColor = NSColor.black.withAlphaComponent(0.3); shadow.set()
NSBezierPath(roundedRect: iconRect, xRadius: 34, yRadius: 34).fill()
NSGraphicsContext.restoreGraphicsState()
NSGraphicsContext.saveGraphicsState()
NSBezierPath(roundedRect: iconRect, xRadius: 34, yRadius: 34).addClip()
icon.draw(in: iconRect)
NSGraphicsContext.restoreGraphicsState()

// Text
func draw(_ s: String, size: CGFloat, weight: NSFont.Weight, color: NSColor, y: CGFloat) {
    let attrs: [NSAttributedString.Key: Any] = [.font: NSFont.systemFont(ofSize: size, weight: weight), .foregroundColor: color]
    NSAttributedString(string: s, attributes: attrs).draw(at: NSPoint(x: 80, y: y))
}
draw("MyBestPhoto", size: 76, weight: .heavy, color: .white, y: 250)
draw("Pick the best shot,", size: 44, weight: .semibold, color: hex(0xEEEBFC), y: 180)
draw("delete the rest", size: 44, weight: .semibold, color: hex(0xEEEBFC), y: 126)
draw("On-device · No accounts · No ads", size: 26, weight: .medium, color: hex(0xD2C6F8), y: 64)

// Phone with the results screen, cut off at the bottom edge
let phoneW = 380.0, bezel = 14.0
let screenH = (phoneW - 2 * bezel) * screen.size.height / screen.size.width
let phoneRect = NSRect(x: W - 80 - phoneW, y: H - 60 - (screenH + 2 * bezel), width: phoneW, height: screenH + 2 * bezel)
NSGraphicsContext.saveGraphicsState()
let phoneShadow = NSShadow(); phoneShadow.shadowBlurRadius = 40; phoneShadow.shadowOffset = NSSize(width: 0, height: -16)
phoneShadow.shadowColor = NSColor.black.withAlphaComponent(0.4); phoneShadow.set()
hex(0x121126).setFill()
NSBezierPath(roundedRect: phoneRect, xRadius: 66, yRadius: 66).fill()
NSGraphicsContext.restoreGraphicsState()
let screenRect = phoneRect.insetBy(dx: bezel, dy: bezel)
NSGraphicsContext.saveGraphicsState()
NSBezierPath(roundedRect: screenRect, xRadius: 52, yRadius: 52).addClip()
screen.draw(in: screenRect)
NSGraphicsContext.restoreGraphicsState()

NSGraphicsContext.restoreGraphicsState()
let data = rep.representation(using: .jpeg, properties: [.compressionFactor: 0.85])!
try! data.write(to: URL(fileURLWithPath: args[3]))
