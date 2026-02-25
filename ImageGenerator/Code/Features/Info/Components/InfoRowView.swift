//
//  InfoRowView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 16.01.2025.
//

import SwiftUI

struct InfoRowView: View {
    
    let iconText: String
    let labelText: LocalizedStringResource
    let backgroundColor: Color
    
    var body: some View {
        HStack {
            Image(systemName: iconText)
                .font(.body)
                .foregroundColor(.white)
                .frame(width: 30, height: 30)
                .background(backgroundColor)
                .clipShape(RoundedRectangle(cornerRadius: 6))
            
            Text(labelText)
                .font(.body) 
                .fontWeight(.medium)
                .truncationMode(.tail)
                .padding(.leading, 5)
                .lineLimit(1)
        }
    }
}
