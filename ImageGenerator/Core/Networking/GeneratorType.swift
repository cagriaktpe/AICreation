//
//  GeneratorType.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 4.04.2025.
//

import Foundation

enum GeneratorType: String {
    case prompt = "Prompt"
    case fastUpscale = "Fast Upscale"
    case creativeUpscale = "Creative Upscale"
    case searchAndRecolor = "Search and Recolor"
    case searchAndReplace = "Search and Replace"
    case removeBackground = "Remove Background"
    case structure = "Structure"
    case cartoon = "Cartoon"
    case genderSwap = "Gender Swap"
    case ageSwap = "Age Swap"
    case faceExpression = "Face Expression"
    case imageToVideo = "Image to Video"
    case faceSwap = "Face Swap"
}
