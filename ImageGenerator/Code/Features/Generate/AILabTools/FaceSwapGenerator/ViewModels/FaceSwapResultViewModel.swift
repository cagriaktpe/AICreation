//
//  FaceSwapResultViewModel.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 9.05.2025.
//

import SwiftUI

final class FaceSwapResultViewModel: ObservableObject {
    @Published var image: UIImage? = nil
    
    init(image: UIImage?) {
        self.image = image
    }
}
