//
//  CreditEarnedView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 13.04.2025.
//

import SwiftUI

struct CreditEarnedView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "checkmark.circle.fill")
                .font(.largeTitle)
                .foregroundColor(.green)
            
            VStack(spacing: 8) {
                Text("Congratulations!")
                
                Text("You have earned 1 credit")
                    .font(.body)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
        .background(Color(UIColor.secondarySystemBackground))
        .cornerRadius(16)
    }
}

#Preview {
    CreditEarnedView()
}
