//
//  UIImage.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 29.04.2025.
//

import SwiftUI

extension UIImage {
    func resized(to newSize: CGSize) -> UIImage {
        let renderer = UIGraphicsImageRenderer(size: newSize)
        print("Resizing image from \(size) to \(newSize)")
        return renderer.image { _ in
            self.draw(in: CGRect(origin: .zero, size: newSize))
        }
    }
}
