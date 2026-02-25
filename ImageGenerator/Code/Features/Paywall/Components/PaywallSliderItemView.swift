//
//  PaywallSliderItemView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 14.05.2025.
//

import SwiftUI

struct PaywallSliderItemView: View {
    let item: PaywallSliderItem

    var body: some View {
        VStack {
            Text(item.title)
                .font(.title)
                .fontWeight(.semibold)
                .multilineTextAlignment(.center)

            Text(item.description)
                .font(.title3)
                .fontWeight(.regular)
                .multilineTextAlignment(.center)

            item.image
                .resizable()
                .scaledToFit()
                .mask(
                    LinearGradient(
                        gradient: Gradient(stops: [
                            .init(color: .black, location: 0.0),
                            .init(color: .black, location: 0.85),
                            .init(color: .clear, location: 1.0),
                        ]),
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
        }
        .padding(.top, 48)
        .frame(maxHeight: .infinity, alignment: .top)
    }
}

#Preview {
    ZStack {
        Color.purple.ignoresSafeArea()

        PaywallSliderItemView(item: .third)
    }
}
