//
//  PhotoShape.swift
//  ImageGenerator
//
//  Created by Samet Çağrı Aktepe on 13.10.2024.
//

import Foundation

enum PhotoShape: String, CaseIterable {
    case square = "1:1"
    case portrait1 = "9:16"
    case portrait2 = "9:21"
    case portrait3 = "2:3"
    case portrait4 = "4:5"
    case landscape1 = "16:9"
    case landscape2 = "21:9"
    case landscape3 = "3:2"
    case landscape4 = "5:4"
}

extension PhotoShape {
    func getCustomText() -> String {
        switch self {
        case .square:
            return "Square (1:1)"
        case .portrait1:
            return "Portrait (9:16)"
        case .portrait2:
            return "Portrait (9:21)"
        case .portrait3:
            return "Portrait (2:3)"
        case .portrait4:
            return "Portrait (4:5)"
        case .landscape1:
            return "Landscape (16:9)"
        case .landscape2:
            return "Landscape (21:9)"
        case .landscape3:
            return "Landscape (3:2)"
        case .landscape4:
            return "Landscape (5:4)"
        }
    }
}
