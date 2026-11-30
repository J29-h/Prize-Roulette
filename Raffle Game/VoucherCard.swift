//
//  VoucherCard.swift
//  Raffle Game
//

import SwiftUI

/// A brand-neutral purchase voucher drawn in SwiftUI.
/// Text scales with the card's width so it works from small grid tiles to the hero view.
struct VoucherCard: View {
    let amount: Int

    static let aspectRatio: CGFloat = 1.6
    /// Where the tear-off stub ends, as a fraction of the width.
    private static let stub: CGFloat = 0.30

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            let corner = w * 0.06
            let notch = w * 0.045
            let stubX = w * Self.stub

            ZStack(alignment: .leading) {
                LinearGradient(
                    colors: [Color(red: 0.42, green: 0.20, blue: 0.72),
                             Color(red: 0.62, green: 0.24, blue: 0.70)],
                    startPoint: .topLeading, endPoint: .bottomTrailing)

                // Stub tint
                Rectangle()
                    .fill(Color(red: 0.98, green: 0.55, blue: 0.22).opacity(0.85))
                    .frame(width: stubX)

                // Perforation between the notches
                Path { p in
                    p.move(to: CGPoint(x: stubX, y: notch * 1.6))
                    p.addLine(to: CGPoint(x: stubX, y: h - notch * 1.6))
                }
                .stroke(.white.opacity(0.6),
                        style: StrokeStyle(lineWidth: max(1, w * 0.007), lineCap: .round,
                                           dash: [w * 0.02, w * 0.022]))

                HStack(spacing: 0) {
                    Image(systemName: "gift.fill")
                        .font(.system(size: w * 0.11, weight: .semibold))
                        .foregroundStyle(.white)
                        .frame(width: stubX)

                    VStack(spacing: h * 0.03) {
                        Text("قسيمة شراء")
                            .font(.system(size: w * 0.055, weight: .semibold, design: .rounded))
                            .opacity(0.85)
                        HStack(alignment: .firstTextBaseline, spacing: w * 0.02) {
                            Text(verbatim: "\(amount)")
                                .font(.system(size: w * 0.15, weight: .heavy, design: .rounded))
                                .monospacedDigit()
                            Text("ر.س")
                                .font(.system(size: w * 0.05, weight: .bold, design: .rounded))
                                .opacity(0.85)
                        }
                        .lineLimit(1)
                        .minimumScaleFactor(0.5)
                    }
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.horizontal, w * 0.04)
                }
            }
            // Ticket shape: rounded card with a notch above and below the perforation
            .mask {
                ZStack {
                    RoundedRectangle(cornerRadius: corner, style: .continuous)
                    Circle().frame(width: notch * 2).position(x: stubX, y: 0)
                        .blendMode(.destinationOut)
                    Circle().frame(width: notch * 2).position(x: stubX, y: h)
                        .blendMode(.destinationOut)
                }
                .compositingGroup()
            }
            .environment(\.layoutDirection, .leftToRight)
        }
        .aspectRatio(Self.aspectRatio, contentMode: .fit)
    }
}

/// Shows a prize's artwork: a drawn voucher for purchase vouchers, otherwise the asset image.
struct PrizeArtwork: View {
    let prize: Prize
    let assetName: String

    var body: some View {
        if let amount = VoucherCard.amount(from: prize.name) {
            VoucherCard(amount: amount)
        } else {
            Image(assetName)
                .resizable()
                .scaledToFit()
        }
    }
}

extension VoucherCard {
    /// Reads the amount from a name like "قسيمة شراء 2000".
    static func amount(from prizeName: String) -> Int? {
        guard prizeName.hasPrefix("قسيمة شراء") else { return nil }
        return prizeName.split(separator: " ").last.flatMap { Int($0) }
    }
}

#Preview {
    VStack(spacing: 20) {
        VoucherCard(amount: 2000).frame(width: 320)
        VoucherCard(amount: 1500).frame(width: 120)
    }
    .padding()
    .background(Color.black)
}
