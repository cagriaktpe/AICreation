//
//  HairstyleGuideImageView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 4.05.2025.
//

import SwiftUI

struct HairstyleGuideImageView: View {
    
    let image: Image
    
    var body: some View {
        image
            .resizable()
            .scaledToFit()
            .frame(width: 100, height: 100)
    }
}
