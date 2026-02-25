//
//  HairstyleGuideView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 4.05.2025.
//

import SwiftUI

struct HairstyleGuideView: View {
    let columns = [
        GridItem(.flexible(), spacing: 0),
        GridItem(.flexible(), spacing: 0),
        GridItem(.flexible(), spacing: 0),
    ]

    var body: some View {
        content
            .navigationTitle("Hairstyle Guide")
            .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - SUB VIEWS

extension HairstyleGuideView {
    var content: some View {
        ScrollView {
            VStack {
                Text("Make sure to follow these rules for the best results.")
                    .font(.subheadline)
                    .frame(maxWidth: .infinity, alignment: .leading)

                LazyVGrid(columns: columns, spacing: 0) {
                    row1
                    row2
                    row3
                    row4
                    row5
                    row6
                    row7
                }
            }

            .padding()
        }
    }

    var row1: some View {
        Group {
            Text("Image Validity")
                .padding()
                .font(.headline)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .border(width: 1, edges: [.leading, .top], color: .gray)

            Text("")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .border(width: 1, edges: [.leading, .top], color: .gray)

            Text("Reason for Invalidity")
                .padding()
                .font(.headline)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .border(width: 1, edges: [.leading, .top, .trailing], color: .gray)
        }
    }

    var row2: some View {
        Group {
            Text("✅")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .border(width: 1, edges: [.leading, .top], color: .gray)

            VStack {
                HairstyleGuideImageView(image: Image("hairstyle-valid-1"))
                HairstyleGuideImageView(image: Image("hairstyle-valid-2"))
                HairstyleGuideImageView(image: Image("hairstyle-valid-3"))
                HairstyleGuideImageView(image: Image("hairstyle-valid-4"))
            }
            .padding(.vertical)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .border(width: 1, edges: [.leading, .top], color: .gray)

            Text("")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .border(width: 1, edges: [.leading, .top, .trailing], color: .gray)
        }
    }

    var row3: some View {
        Group {
            Text("❌")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .border(width: 1, edges: [.leading, .top], color: .gray)

            VStack {
                HairstyleGuideImageView(image: Image("hairstyle-no-face-1"))
                HairstyleGuideImageView(image: Image("hairstyle-no-face-2"))
            }
            .padding(.vertical)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .border(width: 1, edges: [.leading, .top], color: .gray)

            Text("No face")
                .multilineTextAlignment(.center)
                .padding()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .border(width: 1, edges: [.leading, .top, .trailing], color: .gray)
        }
    }

    var row4: some View {
        Group {
            Text("❌")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .border(width: 1, edges: [.leading, .top], color: .gray)

            VStack {
                HairstyleGuideImageView(image: Image("hairstyle-face-incomplete-1"))
                HairstyleGuideImageView(image: Image("hairstyle-face-incomplete-2"))
            }
            .padding(.vertical)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .border(width: 1, edges: [.leading, .top], color: .gray)

            Text("Incomplete face")
                .multilineTextAlignment(.center)
                .padding()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .border(width: 1, edges: [.leading, .top, .trailing], color: .gray)
        }
    }

    var row5: some View {
        Group {
            Text("❌")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .border(width: 1, edges: [.leading, .top], color: .gray)

            VStack {
                HairstyleGuideImageView(image: Image("hairstyle-face-blocked-1"))
                HairstyleGuideImageView(image: Image("hairstyle-face-blocked-2"))
            }
            .padding(.vertical)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .border(width: 1, edges: [.leading, .top], color: .gray)

            Text("Face obscured")
                .multilineTextAlignment(.center)
                .padding()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .border(width: 1, edges: [.leading, .top, .trailing], color: .gray)
        }
    }

    var row6: some View {
        Group {
            Text("❌")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .border(width: 1, edges: [.leading, .top], color: .gray)

            VStack {
                HairstyleGuideImageView(image: Image("hairstyle-face-small-1"))
                HairstyleGuideImageView(image: Image("hairstyle-face-small-2"))
            }
            .padding(.vertical)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .border(width: 1, edges: [.leading, .top], color: .gray)

            Text("Face proportion too small")
                .multilineTextAlignment(.center)
                .padding()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .border(width: 1, edges: [.leading, .top, .trailing], color: .gray)
        }
    }

    var row7: some View {
        Group {
            Text("❌")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .border(width: 1, edges: [.leading, .top, .bottom], color: .gray)

            VStack {
                HairstyleGuideImageView(image: Image("hairstyle-face-big-1"))
                HairstyleGuideImageView(image: Image("hairstyle-face-big-2"))
            }
            .padding(.vertical)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .border(width: 1, edges: [.leading, .top, .bottom], color: .gray)

            Text("The face is too large to edit the hairstyle")
                .multilineTextAlignment(.center)
                .padding()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .border(width: 1, edges: [.leading, .top, .trailing, .bottom], color: .gray)
        }
    }
}

#Preview {
    NavigationStack {
        HairstyleGuideView()
    }
}
