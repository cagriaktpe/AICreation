//
//  Shimmer.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 12.04.2025.
//

import SwiftUI

public struct Shimmer: ViewModifier {
    @State var isInitialState: Bool = true
    
    let opacity: Double
    
    public init(opacity: Double = 0.5) {
        self.opacity = opacity
    }

    public func body(content: Content) -> some View {
        content
            .mask {
                LinearGradient(
                    gradient: .init(colors: [.black.opacity(opacity), .black, .black.opacity(opacity)]),
                    startPoint: isInitialState ? .init(x: -0.3, y: -0.3) : .init(x: 1, y: 1),
                    endPoint: isInitialState ? .init(x: 0, y: 0) : .init(x: 1.3, y: 1.3)
                )
            }
            .animation(.linear(duration: 1.5).delay(0.25).repeatForever(autoreverses: false), value: isInitialState)
            .onAppear {
                isInitialState = false
            }
    }
}
