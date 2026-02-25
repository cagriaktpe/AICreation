//
//  SearchAndReplaceResultViewModel.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 3.04.2025.
//

import SwiftUI

final class SearchAndReplaceResultViewModel: ObservableObject {
    @Published var image: UIImage? = nil
    
    init(image: UIImage?) {
        self.image = image
    }
}
