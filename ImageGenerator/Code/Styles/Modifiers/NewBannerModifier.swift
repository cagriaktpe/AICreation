//
//  NewBannerModifier.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 27.04.2025.
//

import SwiftUI

struct NewBannerModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.headline)
            .fontWeight(.semibold)
            .foregroundStyle(Color.white)
            .padding(8)
            .background {
                Circle()
                    .fill(Color.accentColor.gradient)
            }
            .padding(.top, 3)
    }
}
