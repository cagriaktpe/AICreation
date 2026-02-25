//
//  CartoonGeneratorResultViewModel.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 20.04.2025.
//

import SwiftUI

final class CartoonGeneratorResultViewModel: ObservableObject {
    @Published var image: UIImage? = nil
    
    init(image: UIImage?) {
        self.image = image
    }
}
