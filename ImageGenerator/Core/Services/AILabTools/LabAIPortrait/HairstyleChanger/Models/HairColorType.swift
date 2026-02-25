//
//  HairColorType.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 5.05.2025.
//

import Foundation

enum HairColorType: String, CaseIterable {
    case blonde = "blonde"
    case platinumBlonde = "platinumBlonde"
    case brown = "brown"
    case lightBrown = "lightBrown"
    case blue = "blue"
    case lightBlue = "lightBlue"
    case purple = "purple"
    case lightPurple = "lightPurple"
    case pink = "pink"
    case black = "black"
    case white = "white"
    case grey = "grey"
    case silver = "silver"
    case red = "red"
    case orange = "orange"
    case green = "green"
    case gradient = "gradient"
    case multicolored = "multicolored"
    case darkBlue = "darkBlue"
    case burgundy = "burgundy"
    case darkGreen = "darkGreen"
    
    var description: String {
        switch self {
        case .blonde:
            return "Blonde"
        case .platinumBlonde:
            return "Platinum Blonde"
        case .brown:
            return "Brown"
        case .lightBrown:
            return "Light Brown"
        case .blue:
            return "Blue"
        case .lightBlue:
            return "Light Blue"
        case .purple:
            return "Purple"
        case .lightPurple:
            return "Light Purple"
        case .pink:
            return "Pink"
        case .black:
            return "Black"
        case .white:
            return "White"
        case .grey:
            return "Grey"
        case .silver:
            return "Silver"
        case .red:
            return "Red"
        case .orange:
            return "Orange"
        case .green:
            return "Green"
        case .gradient:
            return "Gradient"
        case .multicolored:
            return "Multicolored"
        case .darkBlue:
            return "Dark Blue"
        case .burgundy:
            return "Burgundy"
        case .darkGreen:
            return "Dark Green"
        }
    }
}
    
