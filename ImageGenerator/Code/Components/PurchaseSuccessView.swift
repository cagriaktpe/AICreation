//
//  PurchaseSuccessView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 7.04.2025.
//

import SwiftUI

struct PurchaseSuccessView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "checkmark.circle.fill")
                .font(.largeTitle)
                .foregroundColor(.green)
            
            VStack(spacing: 8) {
                Text("Purchase Successful")
                
                Text("Thank you for your purchase!")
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
    PurchaseSuccessView()
}
