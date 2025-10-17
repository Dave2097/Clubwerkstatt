//
//  MembershipView.swift
//  Clubwerkstatt
//
//  Created by David Hoyer on 17.10.25.
//
// Features/Membership/MembershipView.swift
import SwiftUI
import CoreImage.CIFilterBuiltins

struct MembershipView: View {
    private let context = CIContext()
    private let filter = CIFilter.qrCodeGenerator()
    private let memberId = "VIP-00012345" // später aus Login/Backend

    var body: some View {
        VStack(spacing: 16) {
            Text("Mitgliedschaft").font(.title2).bold()
            qrImage(from: "clubwerkstatt://member/\(memberId)")
                .resizable().interpolation(.none)
                .scaledToFit().frame(width: 180, height: 180)
                .padding(12).background(.ultraThinMaterial).clipShape(RoundedRectangle(cornerRadius: 20))
            Text("ID: \(memberId)").font(.footnote).foregroundStyle(.secondary)
        }
        .padding()
    }

    private func qrImage(from string: String) -> Image {
        let data = Data(string.utf8)
        filter.setValue(data, forKey: "inputMessage")
        let transform = CGAffineTransform(scaleX: 6, y: 6)
        if let output = filter.outputImage?.transformed(by: transform),
           let cg = context.createCGImage(output, from: output.extent) {
            return Image(decorative: cg, scale: 1.0, orientation: .up)
        }
        return Image(systemName: "xmark.circle")
    }
}
