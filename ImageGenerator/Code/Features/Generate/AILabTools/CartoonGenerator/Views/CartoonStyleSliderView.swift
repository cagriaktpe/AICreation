//
//  CartoonStyleSliderView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 20.04.2025.
//

import SwiftUI

enum CartoonStyle: String, CaseIterable {
    case vintageComic = "Vintage Comic"
    case threeDFairyTale = "3D Fairy Tale"
    case twoDimensional = "2D"
    case elegant = "Elegant"
    case futureTechnology = "Future Technology"
    case traditionalChinese = "Traditional Chinese"
    case generalInBattle = "General in Battle"
    case colorfulCartoon = "Colorful Cartoon"
    case gracefulChinese = "Graceful Chinese"

    var image: Image {
        switch self {
        case .vintageComic:
            return Image("vintage-comic")
        case .threeDFairyTale:
            return Image("3d-fairy-tale")
        case .twoDimensional:
            return Image("two-dimensional-2d")
        case .elegant:
            return Image("refreshing-and-elegant")
        case .futureTechnology:
            return Image("future-technology")
        case .traditionalChinese:
            return Image("traditional-chinese")
        case .generalInBattle:
            return Image("general-in-a-hundred-battles")
        case .colorfulCartoon:
            return Image("colorful-cartoon")
        case .gracefulChinese:
            return Image("graceful-chinese")
        }
    }

    var index: Int {
        switch self {
        case .vintageComic:
            return 0
        case .threeDFairyTale:
            return 1
        case .twoDimensional:
            return 2
        case .elegant:
            return 3
        case .futureTechnology:
            return 4
        case .traditionalChinese:
            return 5
        case .generalInBattle:
            return 6
        case .colorfulCartoon:
            return 7
        case .gracefulChinese:
            return 8
        }
    }
}

struct CartoonStyleSliderView: View {
    @State private var colors = [
        Color.red,
        Color.green,
    ]
    
    @Binding var selectedStyle: CartoonStyle

    var body: some View {
        if #available(iOS 17.0, *) {
            iOS17Slider
        } else {
            iOS16Slider
        }
    }
}

extension CartoonStyleSliderView {
    @available(iOS 17.0, *)
    var iOS17Slider: some View {
        ScrollView(.horizontal) {
            HStack(spacing: 8) {
                ForEach(CartoonStyle.allCases, id: \.self) { style in
                    Button(action: {
                        selectedStyle = style
                    }) {
                        CartoonStyleSliderItemView(description: style.rawValue, image: style.image)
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
                ForEach(CartoonStyle.allCases, id: \.self) { style in
                    Button(action: {
                        selectedStyle = style
                    }) {
                        CartoonStyleSliderItemView(description: style.rawValue, image: style.image)
                            .if(style.index == 0) {
                                $0.padding(.leading)
                            }
                            .if(style.index == CartoonStyle.allCases.count - 1) {
                                $0.padding(.trailing)
                            }
                    }
                }
            }
        }
        .scrollIndicators(.hidden)
    }
}

struct CartoonStyleSliderItemView: View {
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
    CartoonStyleSliderView(selectedStyle: .constant(.vintageComic))
}
