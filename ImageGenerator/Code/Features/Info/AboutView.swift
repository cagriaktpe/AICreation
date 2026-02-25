//
//  AboutView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 16.01.2025.
//

import SwiftUI

struct AboutView: View {
    let feature1: LocalizedStringResource = "Create images from text prompts"
    let feature2: LocalizedStringResource = "Edit and customize images"
    let feature3: LocalizedStringResource = "Generate unique variations"

    var body: some View {
        List {
            VStack(alignment: .leading, spacing: 20) {
                Text("AICreation")
                    .font(.title)
                    .fontWeight(.bold)

                Text("Discover the power of AI with AICreation! Whether you’re looking to generate original artwork, edit existing images, or create exciting variations, AICreation has you covered.")
                    .font(.body)

                Text("Main Features:")
                    .font(.title2)
                    .fontWeight(.bold)

                
                Feature(text: feature1)
                Feature(text: feature2)
                Feature(text: feature3)
                

                // copy right text
                Text("© 2025 Samet Çağrı Aktepe")
                    .font(.body)
                    .fontWeight(.semibold)
            }
        }
        .shadow(radius: 5)
    }
}

struct Feature: View {
    let text: LocalizedStringResource

    var body: some View {
        HStack(alignment: .top) {
            Image(systemName: "circle.fill")
                .font(.system(size: 8))
                .foregroundStyle(Color.accentColor)
                .padding(.top, 6)
            Text(text)
                .font(.body)
        }
    }
}

#Preview {
    AboutView()
}
