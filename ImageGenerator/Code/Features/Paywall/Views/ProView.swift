//
//  ProView.swift
//  ImageGenerator
//
//  Created by Samet Çağrı Aktepe on 12.11.2024.
//

import SwiftUI

struct ProView: View {
    
    @Environment(\.dismiss) var dismiss
    
    @Binding var isPresented: Bool
    
    var body: some View {
        ZStack {
            ScrollView {
                VStack(spacing: 16) {
                    
                    Image("dog")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 240)
                        .cornerRadius(16)
                    
                    featuresSection
                }
                .padding(.top, 64)
                .padding(.horizontal)
            }
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(action: {
                        isPresented = false
                    }) {
                        Image(systemName: "xmark")
                            .foregroundColor(.white)
                            .fontWeight(.semibold)
                    }
                }
            }
            
            VStack {
                Spacer()
                    .frame(height: UIScreen.main.bounds.height / 30)
                Text("PRO")
                Text("AICreation")
            }
            .font(.title)
            .fontWeight(.semibold)
            .padding()
            .frame(maxWidth: .infinity)
            .background(
                LinearGradient(gradient: Gradient(colors: [Color(hue: 0.75, saturation: 0.7, brightness: 0.6), Color(hue: 0.6, saturation: 0.7, brightness: 0.6)]), startPoint: .topLeading, endPoint: .bottomTrailing)

            )
            .frame(maxHeight: .infinity, alignment: .top)
            .ignoresSafeArea()
        }
        .toolbarBackground(.hidden, for: .navigationBar) // <- ADDED
    }
}

extension ProView {
    var featuresSection: some View {
        VStack {
            Section {
                FeatureRow(imageName: "bird.fill", title: "All Features", description: "Unlimited access to all features")
                
                FeatureRow(imageName: "play.rectangle.on.rectangle.fill", title: "Ad-Free Access", description: "Don't watch any ad")
                
                FeatureRow(imageName: "infinity", title: "Unlimited Credits", description: "Generate unlimited images")
            } header: {
                Text("FEATURES")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }
}

#Preview {
    NavigationStack {
        ProView(isPresented: .constant(true))
    }
}
