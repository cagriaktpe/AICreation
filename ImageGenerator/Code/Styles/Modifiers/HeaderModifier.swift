//
//  HeaderModifier.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 26.04.2025.
//

import SwiftUI

struct HeaderModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.headline)
            .fontWeight(.semibold)
            .foregroundColor(.primary)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
