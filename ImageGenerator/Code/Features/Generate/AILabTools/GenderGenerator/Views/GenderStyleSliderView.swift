//
//  GenderStyleSliderView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 21.04.2025.
//

import SwiftUI

enum GenderType: String, CaseIterable {
    case male = "Male"
    case female = "Female"

    var image: Image {
        switch self {
        case .male:
            return Image("genderMan")
        case .female:
            return Image("genderWoman")
        }
    }

    var index: Int {
        switch self {
        case .male:
            return 0
        case .female:
            return 1
        }
    }
}

struct GenderStyleSliderView: View {
    
    @Binding var selectedStyle: GenderType

    var body: some View {
        if #available(iOS 17.0, *) {
            iOS17Slider
        } else {
            iOS16Slider
        }
    }
}

extension GenderStyleSliderView {
    @available(iOS 17.0, *)
    var iOS17Slider: some View {
        ScrollView(.horizontal) {
            HStack(spacing: 8) {
                ForEach(GenderType.allCases, id: \.self) { style in
                    Button(action: {
                        selectedStyle = style
                    }) {
                        GenderStyleItemView(description: style.rawValue, image: style.image)
                            .if(selectedStyle == style) {
                                $0.overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .strokeBorder(Color.accentColor, lineWidth: 5)
                                )
                            }
                            .if(selectedStyle == style) {
                                $0.modifier(Shimmer(opacity: 0.9))
                            }
                    }
                }
            }
            .scrollTargetLayout()
        }
        .scrollIndicators(.hidden)
        .scrollTargetBehavior(.viewAligned)
        .contentMargins(.horizontal, 16, for: .scrollContent)
    }

    var iOS16Slider: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(GenderType.allCases, id: \.self) { style in
                    Button(action: {
                        selectedStyle = style
                    }) {
                        GenderStyleItemView(description: style.rawValue, image: style.image)
                            .if(style.index == 0) {
                                $0.padding(.leading)
                            }
                            .if(style.index == GenderType.allCases.count - 1) {
                                $0.padding(.trailing)
                            }
                    }
                }
            }
        }
        .scrollIndicators(.hidden)
    }
}

struct GenderStyleItemView: View {
    let description: String

    let image: Image
    
    var body: some View {
        image
            .resizable()
            .scaledToFit()
            .frame(height: 150)
            .frame(maxWidth: .infinity)
            .background(Color.white.opacity(0.00001))
            .overlay {
                Color.black.opacity(0.21)
            }
            .cornerRadius(10)
            .overlay(alignment: .bottom) {
                Text(description)
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding(6)
                    .background(Color.white.opacity(0.00001))
                    .cornerRadius(10)
            }
    }
}

#Preview {
    GenderStyleSliderView(selectedStyle: .constant(.male))
}
