//
//  ImageCropType.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 20.04.2025.
//

import Foundation

// MARK: Crop Config
enum ImageCropType: Hashable {
    case circle
    case square
    case portrait
    case landscape
    case custom(CGSize)
    
    func name() -> String {
        switch self {
        case .circle:
            return "Circle"
        case .square:
            return "Square"
        case .portrait:
            return "Portrait"
        case .landscape:
            return "Landscape"
        case .custom(let cgSize):
            return "\(cgSize.width) x \(cgSize.height)"
        }
    }
    
    func size() -> CGSize {
        switch self {
        case .circle:
            return CGSize(width: 300, height: 300)
        case .square:
            return CGSize(width: 288, height: 288)
        case .portrait:
            return CGSize(width: 288, height: 512)
        case .landscape:
            return CGSize(width: 512, height: 288)
        case .custom(let cgSize):
            return cgSize
        }
    }
}
