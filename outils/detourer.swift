import Foundation
import Vision
import CoreImage
import AppKit

// usage: cut <image> <outdir> name:x,y,w,h ...
let args = CommandLine.arguments
let src = NSImage(contentsOfFile: args[1])!
var rect = CGRect(origin: .zero, size: src.size)
let full = src.cgImage(forProposedRect: &rect, context: nil, hints: nil)!
let out = URL(fileURLWithPath: args[2])
let ctx = CIContext()

for spec in args.dropFirst(3) {
    let parts = spec.split(separator: ":")
    let name = String(parts[0])
    let n = parts[1].split(separator: ",").map { CGFloat(Double($0)!) }
    guard let crop = full.cropping(to: CGRect(x: n[0], y: n[1], width: n[2], height: n[3])) else { continue }
    let handler = VNImageRequestHandler(cgImage: crop)
    let req = VNGenerateForegroundInstanceMaskRequest()
    do {
        try handler.perform([req])
        guard let obs = req.results?.first else { print(name, "aucun sujet"); continue }
        // pick the instance under the centre of the crop, else the largest
        let mask = obs.instanceMask
        CVPixelBufferLockBaseAddress(mask, .readOnly)
        let w = CVPixelBufferGetWidth(mask), h = CVPixelBufferGetHeight(mask), rb = CVPixelBufferGetBytesPerRow(mask)
        let p = CVPixelBufferGetBaseAddress(mask)!.assumingMemoryBound(to: UInt8.self)
        var counts = [Int: Int]()
        for y in 0..<h { for x in 0..<w { let v = Int(p[y * rb + x]); if v > 0 { counts[v, default: 0] += 1 } } }
        var pick = Int(p[(h / 2) * rb + w / 2])
        if pick == 0 { pick = counts.max { $0.value < $1.value }?.key ?? 1 }
        CVPixelBufferUnlockBaseAddress(mask, .readOnly)
        let buf = try obs.generateMaskedImage(ofInstances: IndexSet(integer: pick), from: handler, croppedToInstancesExtent: true)
        let ci = CIImage(cvPixelBuffer: buf)
        try ctx.writePNGRepresentation(of: ci, to: out.appendingPathComponent(name + ".png"), format: .RGBA8, colorSpace: CGColorSpace(name: CGColorSpace.sRGB)!)
        print(name, "ok", Int(ci.extent.width), "x", Int(ci.extent.height), "instances:", counts.count, "choisi:", pick)
    } catch { print(name, "erreur", error) }
}
