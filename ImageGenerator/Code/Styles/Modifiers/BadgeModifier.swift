//
//  BadgeModifier.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 27.04.2025.
//

import SwiftUI

struct BadgeModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.subheadline)
            .fontWeight(.semibold)
            .foregroundStyle(Color.accentColor)
            .padding(.vertical, 5)
            .padding(. horizontal, 8)
            .background {
                RoundedRectangle(cornerRadius: 6)
                    .fill(Color.accentColor.opacity(0.3))
            }
    }
}
