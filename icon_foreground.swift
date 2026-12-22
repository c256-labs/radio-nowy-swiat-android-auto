import AppKit

// Adaptive-icon foreground (108dp at xxxhdpi = 432 px): RNŚ wordmark + car badge on a transparent
// layer, kept inside the 66dp safe zone (radius 132 px) that every launcher mask shows.
// Usage: fg <out.png> [preview]   - preview adds a white background and a circular mask.
let size: CGFloat = 432, mid = size / 2
let preview = CommandLine.arguments.count > 2
let ctx = CGContext(data: nil, width: Int(size), height: Int(size), bitsPerComponent: 8, bytesPerRow: 0,
                    space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
if preview {
  ctx.addEllipse(in: CGRect(x: mid - 144, y: mid - 144, width: 288, height: 288)); ctx.clip()
  ctx.setFillColor(NSColor.white.cgColor); ctx.fill(CGRect(x: 0, y: 0, width: size, height: size))
}

let red = NSColor(srgbRed: 0xFF/255, green: 0x5D/255, blue: 0x4A/255, alpha: 1)
let font = NSFont(name: "AvenirNext-DemiBold", size: 104)!
let text = NSAttributedString(string: "RNŚ", attributes: [.font: font, .foregroundColor: red, .kern: -2])
let glyphs = text.boundingRect(with: .zero, options: [.usesLineFragmentOrigin, .usesDeviceMetrics])
NSGraphicsContext.current = NSGraphicsContext(cgContext: ctx, flipped: false)
// Centre the ink (not the line box) horizontally, a little above the middle to leave room for the badge.
text.draw(at: CGPoint(x: mid - glyphs.midX, y: mid + 4 - glyphs.minY - glyphs.height / 2 + 22))

let r: CGFloat = 34, cx = mid + 62, cy = mid - 72
ctx.setFillColor(NSColor.white.cgColor)
ctx.fillEllipse(in: CGRect(x: cx - r - 5, y: cy - r - 5, width: 2 * (r + 5), height: 2 * (r + 5)))
ctx.setFillColor(CGColor(srgbRed: 0x1A/255, green: 0x73/255, blue: 0xE8/255, alpha: 1))
ctx.fillEllipse(in: CGRect(x: cx - r, y: cy - r, width: 2 * r, height: 2 * r))
ctx.setStrokeColor(NSColor.white.cgColor); ctx.setLineCap(.round); ctx.setLineJoin(.round)
let k = r / 72  // badge geometry scaled from the 72 px badge in logo_rns_aa.swift
ctx.setLineWidth(17 * k)
ctx.move(to: CGPoint(x: cx - 36 * k, y: cy - 30 * k)); ctx.addLine(to: CGPoint(x: cx, y: cy + 36 * k))
ctx.addLine(to: CGPoint(x: cx + 36 * k, y: cy - 30 * k)); ctx.strokePath()
ctx.setLineWidth(11 * k)
ctx.move(to: CGPoint(x: cx, y: cy - 31 * k)); ctx.addLine(to: CGPoint(x: cx, y: cy - 6 * k)); ctx.strokePath()

let rep = NSBitmapImageRep(cgImage: ctx.makeImage()!)
try! rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: CommandLine.arguments[1]))
