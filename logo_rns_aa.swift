import AppKit

// RNŚ wordmark in the RNS red on white, with the same car badge as badge.swift.
let size: CGFloat = 512
let ctx = CGContext(data: nil, width: Int(size), height: Int(size), bitsPerComponent: 8, bytesPerRow: 0,
                    space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
ctx.setFillColor(NSColor.white.cgColor); ctx.fill(CGRect(x: 0, y: 0, width: size, height: size))

let red = NSColor(srgbRed: 0xFF/255, green: 0x5D/255, blue: 0x4A/255, alpha: 1)
let font = NSFont(name: CommandLine.arguments[2], size: 150)!
let text = NSAttributedString(string: "RNŚ", attributes: [.font: font, .foregroundColor: red, .kern: -2])
let b = text.boundingRect(with: .zero, options: [.usesLineFragmentOrigin])
NSGraphicsContext.current = NSGraphicsContext(cgContext: ctx, flipped: false)
// Upper-left of centre so the badge in the lower-right corner does not cover the letters.
text.draw(at: CGPoint(x: (size - b.width) / 2 - 20, y: 165 - font.descender * 0.5))

let r: CGFloat = 72, cx: CGFloat = 362, cy: CGFloat = 150
ctx.setFillColor(NSColor.white.cgColor)
ctx.fillEllipse(in: CGRect(x: cx - r - 8, y: cy - r - 8, width: 2 * (r + 8), height: 2 * (r + 8)))
ctx.setFillColor(CGColor(srgbRed: 0x1A/255, green: 0x73/255, blue: 0xE8/255, alpha: 1))
ctx.fillEllipse(in: CGRect(x: cx - r, y: cy - r, width: 2 * r, height: 2 * r))
ctx.setStrokeColor(NSColor.white.cgColor); ctx.setLineCap(.round); ctx.setLineJoin(.round)
ctx.setLineWidth(17)
ctx.move(to: CGPoint(x: cx - 36, y: cy - 30)); ctx.addLine(to: CGPoint(x: cx, y: cy + 36)); ctx.addLine(to: CGPoint(x: cx + 36, y: cy - 30)); ctx.strokePath()
ctx.setLineWidth(11)
ctx.move(to: CGPoint(x: cx, y: cy - 31)); ctx.addLine(to: CGPoint(x: cx, y: cy - 6)); ctx.strokePath()

let rep = NSBitmapImageRep(cgImage: ctx.makeImage()!)
try! rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: CommandLine.arguments[1]))
