//
//  OnboardingView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 7.04.2025.
//

import SwiftUI

struct OnboardingView: View {
    
    @AppStorage("isFirstLaunch") private var isFirstLaunch: Bool = true
    
    @Binding var isPresented: Bool
    
    var body: some View {
        VStack {
            Spacer()

            VStack(spacing: 8) {
                Text("Welcome to AICreation!")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundStyle(.white)
                
                Text("Create anything you want with superior AI technology. We gift you 5 credits to start your journey.")
                    .font(.body)
                    .fontWeight(.medium)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundStyle(.white)
                
                Button(action: {
                    isFirstLaunch = false
                    isPresented = false
                }) {
                    Text("Get Started")
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundStyle(Color.white.gradient)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color("SpecialColor").gradient)
                        .cornerRadius(8)
                        .padding(.top, 16)
                }
            }
            .padding()
        }
        .background {
            Image("paywall_background")
                .resizable()
                .scaledToFill()
                .clipped()
                .ignoresSafeArea()
                .overlay {
                    Color.black.opacity(0.55)
                        .ignoresSafeArea()
                }
        }
    }
}

#Preview {
    OnboardingView(isPresented: .constant(true))
}
