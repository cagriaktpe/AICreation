//
//  AgeSwapResultViewModel.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 27.04.2025.
//

import SwiftUI

final class AgeSwapResultViewModel: ObservableObject {
    @Published var image: UIImage? = nil
    
    init(image: UIImage?) {
        self.image = image
    }
}
