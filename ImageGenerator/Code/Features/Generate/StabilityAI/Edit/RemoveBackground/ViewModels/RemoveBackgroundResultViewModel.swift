//
//  RemoveBackgroundResultViewModel.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 3.04.2025.
//

import SwiftUI

final class RemoveBackgroundResultViewModel: ObservableObject {
    @Published var image: UIImage? = nil
    
    init(image: UIImage?) {
        self.image = image
    }
}
