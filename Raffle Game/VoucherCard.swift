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

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            ZStack {
                RoundedRectangle(cornerRadius: w * 0.07, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [Color(red: 0.36, green: 0.17, blue: 0.62),
                                     Color(red: 0.55, green: 0.22, blue: 0.70),
                                     Color(red: 0.98, green: 0.55, blue: 0.22)],
                            startPoint: .topLeading, endPoint: .bottomTrailing)
                    )

                // Soft decorative circles
                Circle()
                    .fill(.white.opacity(0.10))
                    .frame(width: w * 0.55)
                    .offset(x: -w * 0.38, y: -w * 0.22)
                Circle()
                    .fill(.white.opacity(0.07))
                    .frame(width: w * 0.40)
                    .offset(x: w * 0.40, y: w * 0.22)

                // Perforation line
                Path { p in
                    p.move(to: CGPoint(x: w * 0.30, y: w * 0.06))
                    p.addLine(to: CGPoint(x: w * 0.30, y: geo.size.height - w * 0.06))
                }
                .stroke(.white.opacity(0.45), style: StrokeStyle(lineWidth: max(1, w * 0.008), dash: [w * 0.025, w * 0.02]))

                HStack(spacing: 0) {
                    Image(systemName: "gift.fill")
                        .font(.system(size: w * 0.13))
                        .foregroundStyle(.white)
                        .frame(width: w * 0.30)

                    VStack(spacing: w * 0.01) {
                        Text("\(amount)")
                            .font(.system(size: w * 0.17, weight: .heavy, design: .rounded))
                            .minimumScaleFactor(0.5)
                        Text("ريال")
                            .font(.system(size: w * 0.055, weight: .semibold, design: .rounded))
                            .opacity(0.9)
                        Text("قسيمة شراء")
                            .font(.system(size: w * 0.06, weight: .bold, design: .rounded))
                            .padding(.horizontal, w * 0.04)
                            .padding(.vertical, w * 0.012)
                            .background(Capsule().fill(.white.opacity(0.18)))
                            .padding(.top, w * 0.015)
                    }
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                }
                .environment(\.layoutDirection, .leftToRight)
            }
            .clipShape(RoundedRectangle(cornerRadius: w * 0.07, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: w * 0.07, style: .continuous)
                    .stroke(.white.opacity(0.35), lineWidth: max(1, w * 0.006))
            )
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
