// GeogApex 应用图标
// 简约地球经纬线 + 山脊等高线标志，配地理青绿、海蓝、地貌金渐变。
// 运行：swift scripts/make_icon.swift

import AppKit
import CoreGraphics

let S = 1024
let cs = CGColorSpace(name: CGColorSpace.sRGB)!
let ctx = CGContext(
    data: nil,
    width: S,
    height: S,
    bitsPerComponent: 8,
    bytesPerRow: 0,
    space: cs,
    bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue
)!

func color(hex: UInt32) -> CGColor {
    let r = CGFloat((hex >> 16) & 0xff) / 255
    let g = CGFloat((hex >> 8) & 0xff) / 255
    let b = CGFloat(hex & 0xff) / 255
    return CGColor(colorSpace: cs, components: [r, g, b, 1])!
}

func rgba(hex: UInt32, alpha: CGFloat) -> CGColor {
    let r = CGFloat((hex >> 16) & 0xff) / 255
    let g = CGFloat((hex >> 8) & 0xff) / 255
    let b = CGFloat(hex & 0xff) / 255
    return CGColor(colorSpace: cs, components: [r, g, b, alpha])!
}

let gradient = CGGradient(
    colorsSpace: cs,
    colors: [
        color(hex: 0x0f766e),
        color(hex: 0x2563eb),
        color(hex: 0xd9a441)
    ] as CFArray,
    locations: [0, 0.58, 1]
)!

// CSS linear-gradient(135deg, ...) 的视觉方向：左上青绿 -> 中部海蓝 -> 右下地貌金。
ctx.drawLinearGradient(
    gradient,
    start: CGPoint(x: 0, y: 1024),
    end: CGPoint(x: 1024, y: 0),
    options: [.drawsBeforeStartLocation, .drawsAfterEndLocation]
)

ctx.setLineCap(.round)
ctx.setLineJoin(.round)

let center = CGPoint(x: 512, y: 540)
let radius: CGFloat = 250

func strokeEllipse(_ rect: CGRect, width: CGFloat, stroke: CGColor, shadow: Bool = false) {
    ctx.saveGState()
    if shadow {
        ctx.setShadow(offset: CGSize(width: 0, height: -10), blur: 28, color: rgba(hex: 0x073b55, alpha: 0.34))
    }
    ctx.setStrokeColor(stroke)
    ctx.setLineWidth(width)
    ctx.strokeEllipse(in: rect)
    ctx.restoreGState()
}

func strokePath(_ build: (CGMutablePath) -> Void, width: CGFloat, stroke: CGColor, shadow: Bool = false) {
    let path = CGMutablePath()
    build(path)
    ctx.saveGState()
    if shadow {
        ctx.setShadow(offset: CGSize(width: 0, height: -8), blur: 22, color: rgba(hex: 0x073b55, alpha: 0.28))
    }
    ctx.setStrokeColor(stroke)
    ctx.setLineWidth(width)
    ctx.addPath(path)
    ctx.strokePath()
    ctx.restoreGState()
}

let mainStroke = rgba(hex: 0xf4fbf2, alpha: 0.88)
let softStroke = rgba(hex: 0xc8f3ea, alpha: 0.54)
let highlightStroke = rgba(hex: 0xffffff, alpha: 0.62)
let terrainStroke = rgba(hex: 0xfff4d6, alpha: 0.9)

// Outer globe.
strokeEllipse(CGRect(x: center.x - radius, y: center.y - radius, width: radius * 2, height: radius * 2),
              width: 30,
              stroke: mainStroke,
              shadow: true)

// Latitude lines.
for offset in [-120, 0, 120] as [CGFloat] {
    strokePath({ path in
        path.move(to: CGPoint(x: center.x - 205, y: center.y + offset))
        path.addCurve(to: CGPoint(x: center.x + 205, y: center.y + offset),
                      control1: CGPoint(x: center.x - 90, y: center.y + offset + 44),
                      control2: CGPoint(x: center.x + 90, y: center.y + offset + 44))
    }, width: offset == 0 ? 18 : 16, stroke: offset == 0 ? mainStroke : softStroke)
}

// Meridians.
for scale in [0.42, 0.78] as [CGFloat] {
    strokePath({ path in
        path.move(to: CGPoint(x: center.x, y: center.y - 235))
        path.addCurve(to: CGPoint(x: center.x, y: center.y + 235),
                      control1: CGPoint(x: center.x - radius * scale, y: center.y - 92),
                      control2: CGPoint(x: center.x - radius * scale, y: center.y + 92))
    }, width: 16, stroke: softStroke)

    strokePath({ path in
        path.move(to: CGPoint(x: center.x, y: center.y - 235))
        path.addCurve(to: CGPoint(x: center.x, y: center.y + 235),
                      control1: CGPoint(x: center.x + radius * scale, y: center.y - 92),
                      control2: CGPoint(x: center.x + radius * scale, y: center.y + 92))
    }, width: 16, stroke: softStroke)
}

// Mountain ridge inside the globe, a clearer geography mark than a letter.
strokePath({ path in
    path.move(to: CGPoint(x: 306, y: 615))
    path.addLine(to: CGPoint(x: 425, y: 485))
    path.addLine(to: CGPoint(x: 508, y: 574))
    path.addLine(to: CGPoint(x: 604, y: 438))
    path.addLine(to: CGPoint(x: 724, y: 615))
}, width: 32, stroke: terrainStroke, shadow: true)

// Contour/terrain base line.
strokePath({ path in
    path.move(to: CGPoint(x: 346, y: 688))
    path.addCurve(to: CGPoint(x: 680, y: 688),
                  control1: CGPoint(x: 430, y: 738),
                  control2: CGPoint(x: 586, y: 638))
}, width: 18, stroke: highlightStroke)

// Small upper-left highlight to make the mark feel less flat.
strokePath({ path in
    path.move(to: CGPoint(x: 345, y: 395))
    path.addCurve(to: CGPoint(x: 475, y: 310),
                  control1: CGPoint(x: 370, y: 345),
                  control2: CGPoint(x: 420, y: 318))
}, width: 14, stroke: rgba(hex: 0xffffff, alpha: 0.42))

let img = ctx.makeImage()!
let rep = NSBitmapImageRep(cgImage: img)
let png = rep.representation(using: .png, properties: [:])!
let out = URL(fileURLWithPath: "GeogApex/Resources/Assets.xcassets/AppIcon.appiconset/AppIcon-1024.png")
try png.write(to: out)
print("icon written to \(out.path) (no alpha)")
