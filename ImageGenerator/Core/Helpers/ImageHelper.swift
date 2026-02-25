//
//  ImageHelper.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 29.04.2025.
//

import SwiftUI

class ImageHelper {
    static let shared = ImageHelper()
    
    private init() {}
    
    private let maxImageSizeInBytes = 3 * 1024 * 1024
    private let maxImageSize = CGSize(width: 1920, height: 1080)
    
    func compressImageIfNeeded(_ image: UIImage) -> Data {
        if let imageData = image.jpegData(compressionQuality: 1), imageData.count >= maxImageSizeInBytes {
            var compressionQuality: CGFloat = 0.8
            while let compressedData = image.jpegData(compressionQuality: compressionQuality),
                  compressedData.count >= maxImageSizeInBytes,
                  compressionQuality > 0.1 {
                compressionQuality -= 0.1
            }
            
            if let finalCompressedData = image.jpegData(compressionQuality: compressionQuality) {
                print("Compressed image size: \(finalCompressedData.count / 1024) KB")
                return finalCompressedData
            }
        }
        
        return image.jpegData(compressionQuality: 1) ?? Data()
    }
    
    func resizeImageIfNeeded(_ image: UIImage) -> UIImage {
        if image.size.width > maxImageSize.width || image.size.height > maxImageSize.height {
            let aspectRatio = image.size.width / image.size.height
            let newSize: CGSize
            
            if aspectRatio > 1 {
                newSize = CGSize(width: maxImageSize.width, height: maxImageSize.width / aspectRatio)
            } else {
                newSize = CGSize(width: maxImageSize.height * aspectRatio, height: maxImageSize.height)
            }
            
            return image.resized(to: newSize)
        }
        
        return image
    }
    
}
