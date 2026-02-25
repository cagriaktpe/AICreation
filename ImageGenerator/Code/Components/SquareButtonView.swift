//
//  SquareButtonView.swift
//  ImageGenerator
//
//  Created by Samet Çağrı Aktepe on 24.09.2024.
//

import SwiftUI

struct SquareButtonView: View {
    let imageName: String
    let caption: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Image(systemName: imageName)
                    .font(.title2)
                    .foregroundColor(.accentColor)
                    .padding(20)
                    .background(Color.accentColor.opacity(0.2))
                    .cornerRadius(8)
                
                Text(caption)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
    }
}
