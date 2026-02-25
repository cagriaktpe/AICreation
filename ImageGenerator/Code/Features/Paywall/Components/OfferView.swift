//
//  OfferView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 13.05.2025.
//

import RevenueCat
import SwiftUI

struct OfferView: View {
    var package: Package

    let action: () -> Void

    var topNote: String {
        switch package.identifier {
        case "$rc_monthly_pro":
            return "Creative Kickoff"
        case "$rc_monthly_plus":
            return "Studio Boost"
        case "$rc_monthly_prime":
            return "Elite Vision"
        default:
            return ""
        }
    }

    var title: String {
        switch package.identifier {
        case "$rc_monthly_pro":
            return "Pro"
        case "$rc_monthly_plus":
            return "Plus"
        case "$rc_monthly_prime":
            return "Prime"
        default:
            return ""
        }
    }

    var description: String {
        switch package.identifier {
        case "$rc_monthly_pro":
            return "200 credits"
        case "$rc_monthly_plus":
            return "400 + 40 credits"
        case "$rc_monthly_prime":
            return "800 + 80 credits"
        default:
            return ""
        }
    }

    var bottomNote: [(Image, String)] {
        switch package.identifier {
        case "$rc_monthly_pro":
            return [
                (Image(systemName: "infinity"), "All access to image and video generators"),
                (Image(systemName: "cloud"), "Cloud storage for generations"),
            ]
        case "$rc_monthly_plus":
            return [
                (Image(systemName: "crown"), "Our most popular plan"),
                (Image(systemName: "cloud"), "Cloud storage for generations"),
            ]
        case "$rc_monthly_prime":
            return [
                (Image(systemName: "infinity"), "All access to image and video generators"),
                (Image(systemName: "cloud"), "Cloud storage for generations"),
            ]
        default:
            return []
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(topNote.uppercased())
                .foregroundStyle(Color.primary)
                .font(.caption)
                .fontWeight(.bold)
                .padding(8)
                .padding(.horizontal, 4)
                .background(Color.black)
                .clipShape(Capsule())

            VStack(alignment: .leading, spacing: 8) {
                Text(package.storeProduct.localizedTitle)
                    .font(.title)
                    .foregroundStyle(Color.primary)

                Text(description)
                    .font(.title2)
                    .foregroundStyle(Color.secondary)
            }

            if let periodUnit = package.storeProduct.subscriptionPeriod?.unit {
                VStack(alignment: .leading, spacing: 5) {
                    Group {
                        Text("\(package.storeProduct.localizedPriceString)")
                            .font(.title2)
                            +
                            Text(" / ")
                            .font(.title3)
                            +
                            Text("\(periodUnit)")
                            .font(.title3)
                    }
                    .foregroundStyle(Color.primary)

                    if periodUnit == .month {
                        Text("\(description) resets monthly")
                            .font(.headline)
                            .foregroundStyle(Color.secondary)
                    }
                }
            }

            Button(action: action) {
                Text("Continue")
                    .shadow(color: Color.black.opacity(0.2), radius: 4, x: 0, y: 2)
                    .font(.title3)
                    .fontWeight(.semibold)
                    .foregroundStyle(Color.white)
                    .padding(12)
                    .frame(maxWidth: .infinity)
                    .background(Color.blue)
                    .cornerRadius(16)
                    .padding(.vertical, 5)
            }

            ForEach(bottomNote, id: \.1) { note in
                OfferBottomNoteView(image: note.0, text: note.1)
            }
        }
        .padding(20)
        .background(.thickMaterial)
        .cornerRadius(16)
    }
}
