#!/usr/bin/env swift
import Foundation
import CoreGraphics
import ImageIO
import UniformTypeIdentifiers

// Helvet Studio Icon Generator Template
// Generates:
// 1. macOS AppIcon.appiconset (all 10 HIG sizes, 824/1024 padded squircle + drop shadow + rim)
// 2. iOS AppIcon-1024.png (full-bleed OPAQUE 1024x1024 RGB — zero white border!)
// 3. BrandMark.imageset (monochrome template glyph)
//
// Customize `accentColor` and `drawAppGlyph(...)` for your app, then run:
//   swift scripts/generate-branding.swift

let repoRoot = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
let macIconDir = repoRoot.appendingPathComponent("App/Resources/Assets.xcassets/AppIcon.appiconset", isDirectory: true)
let iosIconDir = repoRoot.appendingPathComponent("AppIOS/Resources/Assets.xcassets/AppIcon.appiconset", isDirectory: true)
let brandMarkDir = repoRoot.appendingPathComponent("App/Resources/Assets.xcassets/BrandMark.imageset", isDirectory: true)

// Choose your app's registered Helvet accent (example: Alpine Cobalt #1F56B8)
let appAccentColor = CGColor(srgbRed: 0.122, green: 0.337, blue: 0.722, alpha: 1.0)
let swissIvory = CGColor(srgbRed: 0.972, green: 0.968, blue: 0.955, alpha: 1.0)

func makeBitmapContext(size: Int, opaque: Bool = false) -> CGContext {
    let cs = CGColorSpace(name: CGColorSpace.sRGB)!
    let alphaInfo: CGImageAlphaInfo = opaque ? .noneSkipLast : .premultipliedLast
    let ctx = CGContext(
        data: nil,
        width: size,
        height: size,
        bitsPerComponent: 8,
        bytesPerRow: 0,
        space: cs,
        bitmapInfo: alphaInfo.rawValue
    )!
    ctx.interpolationQuality = .high
    ctx.setAllowsAntialiasing(true)
    ctx.setShouldAntialias(true)
    return ctx
}

func writePNG(_ ctx: CGContext, to url: URL) throws {
    guard let img = ctx.makeImage(),
          let dest = CGImageDestinationCreateWithURL(url as CFURL, UTType.png.identifier as CFString, 1, nil) else {
        fatalError("Failed to create PNG at \(url.path)")
    }
    CGImageDestinationAddImage(dest, img, nil)
    guard CGImageDestinationFinalize(dest) else {
        fatalError("Failed to finalize PNG at \(url.path)")
    }
}

func drawObsidianBackground(in ctx: CGContext, rect: CGRect, fullSize s: CGFloat) {
    let cs = CGColorSpace(name: CGColorSpace.sRGB)!
    let bgColors = [
        CGColor(srgbRed: 0.185, green: 0.195, blue: 0.220, alpha: 1.0), // Top graphite sheen
        CGColor(srgbRed: 0.105, green: 0.112, blue: 0.128, alpha: 1.0), // Mid obsidian
        CGColor(srgbRed: 0.068, green: 0.072, blue: 0.085, alpha: 1.0)  // Deep base
    ] as CFArray
    let bgGrad = CGGradient(colorsSpace: cs, colors: bgColors, locations: [0.0, 0.52, 1.0])!
    ctx.drawLinearGradient(
        bgGrad,
        start: CGPoint(x: rect.midX, y: rect.maxY),
        end: CGPoint(x: rect.midX, y: rect.minY),
        options: []
    )

    let glowColors = [
        CGColor(srgbRed: 1, green: 1, blue: 1, alpha: 0.095),
        CGColor(srgbRed: 1, green: 1, blue: 1, alpha: 0.0)
    ] as CFArray
    let glowGrad = CGGradient(colorsSpace: cs, colors: glowColors, locations: [0.0, 1.0])!
    ctx.drawRadialGradient(
        glowGrad,
        startCenter: CGPoint(x: rect.midX, y: rect.maxY * 0.96),
        startRadius: 0,
        endCenter: CGPoint(x: rect.midX, y: rect.maxY * 0.72),
        endRadius: rect.width * 0.68,
        options: []
    )
    _ = s
}

/// Replace this placeholder with your app's minimalist geometric glyph.
/// Keep it bold, Dieter Rams-simple, in `primaryColor` (Swiss Ivory) with ONE `accentColor` detail.
func drawAppGlyph(
    in ctx: CGContext,
    center: CGPoint,
    height: CGFloat,
    primaryColor: CGColor,
    accentColor: CGColor,
    withSubtleDepth: Bool
) {
    ctx.saveGState()
    if withSubtleDepth {
        ctx.setShadow(
            offset: CGSize(width: 0, height: -height * 0.022),
            blur: height * 0.045,
            color: CGColor(srgbRed: 0, green: 0, blue: 0, alpha: 0.42)
        )
    }

    let strokeW = height * 0.098
    let frame = CGRect(x: center.x - height * 0.42, y: center.y - height * 0.42, width: height * 0.84, height: height * 0.84)
    ctx.setStrokeColor(primaryColor)
    ctx.setLineWidth(strokeW)
    let path = CGPath(roundedRect: frame, cornerWidth: height * 0.16, cornerHeight: height * 0.16, transform: nil)
    ctx.addPath(path)
    ctx.strokePath()

    // Single precision accent dot
    let dotD = height * 0.18
    ctx.setFillColor(accentColor)
    ctx.fillEllipse(in: CGRect(x: center.x - dotD / 2, y: center.y - dotD / 2, width: dotD, height: dotD))

    ctx.restoreGState()
}

func renderMacIcon(size px: Int) -> CGContext {
    let ctx = makeBitmapContext(size: px, opaque: false)
    let s = CGFloat(px)
    let plateSize = s * (824.0 / 1024.0)
    let origin = (s - plateSize) / 2.0
    let plateRect = CGRect(x: origin, y: origin, width: plateSize, height: plateSize)
    let cornerR = plateSize * 0.225
    let platePath = CGPath(roundedRect: plateRect, cornerWidth: cornerR, cornerHeight: cornerR, transform: nil)

    ctx.saveGState()
    ctx.setShadow(offset: CGSize(width: 0, height: -s * 0.014), blur: s * 0.032, color: CGColor(srgbRed: 0, green: 0, blue: 0, alpha: 0.34))
    ctx.setFillColor(CGColor(srgbRed: 0.10, green: 0.105, blue: 0.12, alpha: 1.0))
    ctx.addPath(platePath)
    ctx.fillPath()
    ctx.restoreGState()

    ctx.saveGState()
    ctx.addPath(platePath)
    ctx.clip()
    drawObsidianBackground(in: ctx, rect: plateRect, fullSize: s)
    let rimInset = max(1, s * 0.0025)
    let rimRect = plateRect.insetBy(dx: rimInset, dy: rimInset)
    let rimPath = CGPath(roundedRect: rimRect, cornerWidth: cornerR - rimInset, cornerHeight: cornerR - rimInset, transform: nil)
    ctx.setStrokeColor(CGColor(srgbRed: 1, green: 1, blue: 1, alpha: 0.14))
    ctx.setLineWidth(max(1.0, s * 0.003))
    ctx.addPath(rimPath)
    ctx.strokePath()
    ctx.restoreGState()

    drawAppGlyph(in: ctx, center: CGPoint(x: s / 2, y: s / 2), height: plateSize * 0.565, primaryColor: swissIvory, accentColor: appAccentColor, withSubtleDepth: px >= 64)
    return ctx
}

func renderIOSIcon(size px: Int) -> CGContext {
    let ctx = makeBitmapContext(size: px, opaque: true)
    let s = CGFloat(px)
    drawObsidianBackground(in: ctx, rect: CGRect(x: 0, y: 0, width: s, height: s), fullSize: s)
    drawAppGlyph(in: ctx, center: CGPoint(x: s / 2, y: s / 2), height: s * 0.565, primaryColor: swissIvory, accentColor: appAccentColor, withSubtleDepth: px >= 64)
    return ctx
}

print("Helvet icon generator template ready. Wire output paths and customize drawAppGlyph().")
