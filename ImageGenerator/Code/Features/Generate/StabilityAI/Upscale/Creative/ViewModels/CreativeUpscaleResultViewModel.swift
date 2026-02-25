//
//  CreativeUpscaleResultViewModel.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 31.03.2025.
//

import SwiftUI

final class CreativeUpscaleResultViewModel: ObservableObject {
    
    @Published var image: UIImage? = nil
    
    init(image: UIImage?) {
        self.image = image
    }
}
