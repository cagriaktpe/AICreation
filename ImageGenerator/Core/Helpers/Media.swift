//
//  Media.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 2.04.2025.
//

import SwiftUI

struct Media {
    let key: String
    let fileName: String
    let data: Data
    let mimeType: String
    
    init?(withImage image: UIImage, forKey key: String) {
        self.key = key
        self.mimeType = "image/jpeg"
        self.fileName = "\(UUID().uuidString).jpeg"
        let resizedImage = ImageHelper.shared.resizeImageIfNeeded(image)
        self.data = ImageHelper.shared.compressImageIfNeeded(resizedImage)
    }
}
