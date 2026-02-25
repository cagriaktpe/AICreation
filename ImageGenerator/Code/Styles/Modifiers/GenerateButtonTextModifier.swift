//
//  GenerateButtonTextModifier.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 26.04.2025.
//

import SwiftUI

struct GenerateButtonTextModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.headline)
            .fontWeight(.semibold)
            .foregroundStyle(Color.white.gradient)
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.accentColor.gradient)
            .cornerRadius(8)
    }
}
