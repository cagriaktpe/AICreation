//
//  FaceExpressionGeneratorResultViewModel.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 29.04.2025.
//

import SwiftUI

final class FaceExpressionGeneratorResultViewModel: ObservableObject {
    
    @Published var image: UIImage? = nil
    
    init(image: UIImage?) {
        self.image = image
    }
}
