//
//  ComebackLaterView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 13.04.2025.
//

import SwiftUI

struct ComebackLaterView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "xmark.circle.fill")
                .font(.largeTitle)
                .foregroundColor(.orange)
            
            VStack(spacing: 8) {
                Text("Comeback Later")
                
                Text("You have watched all the videos for today. Please comeback tomorrow.")
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }
        }
        .padding()
        .background(Color(UIColor.secondarySystemBackground))
        .cornerRadius(16)
    }
}

#Preview {
    ComebackLaterView()
}
