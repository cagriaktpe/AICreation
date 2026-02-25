//
//  FootnoteModifier.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 26.04.2025.
//

import SwiftUI

struct FootnoteModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .foregroundColor(.secondary)
            .font(.footnote)
            .multilineTextAlignment(.leading)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
