//
//  SpecialSliderView.swift
//  ImageGenerator
//
//  Created by Samet Çağrı Aktepe on 6.10.2024.
//

import SwiftUI

struct SpecialSliderView: View {
    var body: some View {
        if #available(iOS 17.0, *) {
            iOS17Slider
        } else {
            iOS16Slider
        }
    }
}

extension SpecialSliderView {
    @available(iOS 17.0, *)
    var iOS17Slider: some View {
        ScrollView(.horizontal) {
            HStack(spacing: 8) {
                
                NavigationLink {
                    FaceSwapGeneratorView()
                } label: {
                    SliderItemView(description: "Face Swap", image: Image("face-swap"))
                }
                
                NavigationLink {
                    FaceExpressionGeneratorView()
                } label: {
                    SliderItemView(description: "Face Expression Changer", image: Image("facial-expression-generator"))
                }
                
                NavigationLink {
                    AgeSwapView()
                } label: {
                    SliderItemView(description: "Age Swap", image: Image("age-swap"))
                }
                
                NavigationLink {
                    CartoonGeneratorView()
                } label: {
                    SliderItemView(description: "Cartoon Generator", image: Image("cartoon-generator"))
                }

                NavigationLink {
                    GenderGeneratorView()
                } label: {
                    SliderItemView(description: "Gender Swap", image: Image("gender-swap"))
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
                
                NavigationLink {
                    FaceSwapGeneratorView()
                } label: {
                    SliderItemView(description: "Face Swap", image: Image("face-swap"))
                }
                
                NavigationLink {
                    FaceExpressionGeneratorView()
                } label: {
                    SliderItemView(description: "Face Expression Changer", image: Image("facial-expression-generator"))
                }
                
                NavigationLink {
                    AgeSwapView()
                } label: {
                    SliderItemView(description: "Age Swap", image: Image("age-swap"))
                }
                
                NavigationLink {
                    CartoonGeneratorView()
                } label: {
                    SliderItemView(description: "Cartoon Generator", image: Image("cartoon-generator"))
                }

                NavigationLink {
                    GenderGeneratorView()
                } label: {
                    SliderItemView(description: "Gender Swap", image: Image("gender-swap"))
                }
            }
        }
        .scrollIndicators(.hidden)
    }
}

struct SliderItemView: View {
    let description: String

    let image: Image

    var body: some View {
        image
            .resizable()
            .scaledToFit()
            .frame(height: 180)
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
            }
            .overlay(alignment: .topLeading) {
                Text("Before")
                    .font(.footnote)
                    .foregroundColor(.white)
                    .padding(.vertical, 6)
                    .padding(.horizontal, 8)
            }
            .overlay(alignment: .topTrailing) {
                Text("After")
                    .font(.footnote)
                    .foregroundColor(.white)
                    .padding(6)
            }
        
    }
}

#Preview {
    SpecialSliderView()
}
