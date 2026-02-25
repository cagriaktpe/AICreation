//
//  FeatureRow.swift
//  ImageGenerator
//
//  Created by Samet Çağrı Aktepe on 8.11.2024.
//

import SwiftUI

extension PaywallView {
    struct FeatureRow: View {
        var feature: String
        
        let isSmallDevice = UIScreen.main.bounds.width <= 375
        
        var body: some View {
            HStack {
                Image(systemName: "checkmark.circle")
                    .foregroundColor(.green)
                
                Text(feature)
            }
            .font(isSmallDevice ? .subheadline : .body)
        }
    }
}
