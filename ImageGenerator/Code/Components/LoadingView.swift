//
//  LoadingView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 25.03.2025.
//

import SwiftUI
import Lottie

struct LoadingView: View {
    
    @State private var loadingText: [String] = "Generating...".map { String($0) }
    @State private var counter: Int = 0
    @State private var loops: Int = 0
    
    private let timer = Timer.publish(every: 0.1, on: .main, in: .common).autoconnect()
    
    var body: some View {
        LottieView(animation: .named("LottieLoading"))
            .playbackMode(.playing(.toProgress(1, loopMode: .loop)))
            .frame(width: 128, height: 128)
            .overlay(alignment: .bottom) {
                HStack(spacing: 0) {
                    ForEach(loadingText.indices, id: \.self) { index in
                        Text(loadingText[index])
                            .offset(y: 8)
                            .font(.headline)
                            .foregroundColor(.white)
                            .offset(y: counter == index ? -5 : 0)
                    }
                }
                .transition(AnyTransition.scale.animation(.easeIn))
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.black.opacity(0.5))
            .onReceive(timer) { _ in
                withAnimation(.spring) {
                    let lastIndex = loadingText.count - 1
                    
                    if counter == lastIndex {
                        counter = 0
                        loops += 1
                    } else {
                        counter += 1
                    }
                }
            }
    }
}

#Preview {
    LoadingView()
}
