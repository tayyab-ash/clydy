// Renders the app-icon PNGs (ic_16.png … ic_1024.png) from the mascot art in
// Sources/Mascot.swift. Driven by tools/makeicon.sh, which assembles them into
// AppIcon.icns. Usage: makeicon <output-dir>

import Cocoa
func rgbCG(_ v: UInt32) -> CGColor {
    CGColor(srgbRed: CGFloat((v>>16)&0xFF)/255, green: CGFloat((v>>8)&0xFF)/255, blue: CGFloat(v&0xFF)/255, alpha: 1)
}
func drawIcon(_ size: CGFloat) -> NSBitmapImageRep {
    let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: Int(size), pixelsHigh: Int(size),
        bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false,
        colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
    let c = NSGraphicsContext.current!.cgContext
    let r = CGRect(x: 0, y: 0, width: size, height: size)
    let corner = size * 0.2237
    c.addPath(CGPath(roundedRect: r, cornerWidth: corner, cornerHeight: corner, transform: nil)); c.clip()
    c.setFillColor(CGColor(srgbRed: 1, green: 1, blue: 1, alpha: 1))   // pure white background
    c.fill(r)
    // mascot grid is ~107 wide x 86 tall; centre it with padding
    let mW: CGFloat = 107, mH: CGFloat = 86
    let pad = size * 0.22
    let scale = min((size - pad*2)/mW, (size - pad*2)/mH)
    let drawW = mW*scale, drawH = mH*scale
    c.translateBy(x: (size-drawW)/2, y: (size+drawH)/2 + size*0.02)
    c.scaleBy(x: scale, y: -scale)
    var p = Pose(); p.eyes = .happy; p.eyeDX = 3
    Renderer.drawMascot(c, p)
    NSGraphicsContext.restoreGraphicsState()
    return rep
}
let out = CommandLine.arguments[1]
for s in [16,32,64,128,256,512,1024] {
    let rep = drawIcon(CGFloat(s))
    let data = rep.representation(using: .png, properties: [:])!
    try! data.write(to: URL(fileURLWithPath: "\(out)/ic_\(s).png"))
}
print("icons rendered")
