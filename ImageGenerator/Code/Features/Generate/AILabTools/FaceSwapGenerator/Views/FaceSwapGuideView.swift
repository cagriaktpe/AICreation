//
//  FaceSwapGuideView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 9.05.2025.
//

import SwiftUI

struct FaceSwapGuideView: View {
    let columns = [
        GridItem(.flexible(), spacing: 0),
        GridItem(.flexible(), spacing: 0),
        GridItem(.flexible(), spacing: 0),
    ]

    var body: some View {
        content
            .navigationTitle("Face Swap Guide")
            .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - SUB VIEWS

extension FaceSwapGuideView {
    var content: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 0) {
                row1
                row2
            }
            .padding()
        }
    }

    var row1: some View {
        Group {
            Text("TEMPLATE IMAGE")
                .padding()
                .font(.headline)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .border(width: 1, edges: [.leading, .top], color: .gray)

            Text("TARGET IMAGE")
                .padding()
                .font(.headline)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .border(width: 1, edges: [.leading, .top], color: .gray)

            Text("RESULT IMAGE")
                .padding()
                .font(.headline)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .border(width: 1, edges: [.leading, .top, .trailing], color: .gray)
        }
    }

    var row2: some View {
        Group {
            Image("face-swap-template")
                .resizable()
                .scaledToFit()
                .padding()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .border(width: 1, edges: [.leading, .top, .bottom], color: .gray)

            Image("face-swap-target")
                .resizable()
                .scaledToFit()
                .padding()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .border(width: 1, edges: [.leading, .top, .bottom], color: .gray)

            Image("face-swap-result")
                .resizable()
                .scaledToFit()
                .padding()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .border(width: 1, edges: [.leading, .top, .trailing, .bottom], color: .gray)
        }
    }
}

#Preview {
    NavigationStack {
        FaceSwapGuideView()
    }
}
