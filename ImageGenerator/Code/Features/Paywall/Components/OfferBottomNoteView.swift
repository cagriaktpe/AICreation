//
//  OfferBottomNoteView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 13.05.2025.
//

import SwiftUI

struct OfferBottomNoteView: View {
    var image: Image
    var text: String

    var body: some View {
        HStack {
            image
                .fontWeight(.bold)
                .foregroundStyle(Color.secondary)
                .frame(width: 24, height: 24)
            
            Text(text)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundStyle(Color.secondary)
        }
    }

}
