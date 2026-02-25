//
//  SubheadlineModifier.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 26.04.2025.
//

import SwiftUI

struct SubheadlineModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .foregroundColor(.secondary)
            .font(.subheadline)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
