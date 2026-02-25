//
//  GenderGeneratorResultViewModel.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 21.04.2025.
//

import SwiftUI

final class GenderGeneratorResultViewModel: ObservableObject {
    
    @Published var image: UIImage? = nil
    
    init(image: UIImage?) {
        self.image = image
    }
}
