//
//  UpscaleCategoriesView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 17.03.2025.
//

import SwiftUI

struct UpscaleCategoriesView: View {
    
    @State private var showFastUpscaleView = false
    @State private var showCreativeUpscaleView = false
    
    var body: some View {
        ScrollView {
            content
        }
        .navigationTitle("Upscale")
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $showFastUpscaleView) {
            FastUpscaleView()
        }
        .navigationDestination(isPresented: $showCreativeUpscaleView) {
            CreativeUpscaleView()
        }
    }
}

// MARK: - SUB VIEWS

extension UpscaleCategoriesView {
    var content: some View {
        VStack(spacing: 16) {
            
            Text("Choose your favorite")
                .font(.title)
                .fontWeight(.semibold)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            Button(action: {
                showFastUpscaleView = true
            }) {
                let url = URL(fileURLWithPath: Bundle.main.path(forResource: "fast-upscale", ofType: "mp4")!)
                
                VStack(spacing: 8) {
                    VideoPlayerView(url: url)
                    
                    Text("Fast Upscale")
                        .font(.headline)
                        .fontWeight(.semibold)
                }
            }
            .tint(.primary)

            Button(action: {
                showCreativeUpscaleView = true
            }) {
                let url = URL(fileURLWithPath: Bundle.main.path(forResource: "stable-image-upscale", ofType: "mp4")!)
                
                VStack(spacing: 8) {
                    VideoPlayerView(url: url)
                    
                    Text("Creative Upscale")
                        .font(.headline)
                        .fontWeight(.semibold)
                }
            }
            .tint(.primary)
        }
        .padding()
    }
}

#Preview {
    NavigationStack {
        UpscaleCategoriesView()
    }
}
