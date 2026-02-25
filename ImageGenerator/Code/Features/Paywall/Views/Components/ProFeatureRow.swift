//
//  FeatureRow.swift
//  ImageGenerator
//
//  Created by Samet Çağrı Aktepe on 12.11.2024.
//

import SwiftUI

extension ProView {
    struct FeatureRow: View {
        
        let imageName: String
        let title: String
        let description: String
        
        var body: some View {
            HStack(spacing: 12) {
                Image(systemName: imageName)
                    .font(.largeTitle)
                    .foregroundColor(Color.accentColor)
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .fontWeight(.semibold)
                    
                    Text(description)
                }
                
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(.secondarySystemBackground))
            }
        }
    }
}
