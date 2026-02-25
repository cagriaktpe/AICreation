//
//  StabilityAIEndpoints.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 4.04.2025.
//

import Foundation

enum StabilityAIEndpoints {
    case generate
    case fastUpscale
    case creativeUpscale
    case fetchResult(id: String)
    case searchAndRecolor
    case searchAndReplace
    case removeBackground
    case structure
    case startVideoGeneration
    
    var url: String {
        switch self {
        case .generate:
            return "https://api.stability.ai/v2beta/stable-image/generate/core"
        case .fastUpscale:
            return "https://api.stability.ai/v2beta/stable-image/upscale/fast"
        case .creativeUpscale:
            return "https://api.stability.ai/v2beta/stable-image/upscale/creative"
        case .fetchResult(let id):
            return "https://api.stability.ai/v2beta/results/\(id)"
        case .searchAndRecolor:
            return "https://api.stability.ai/v2beta/stable-image/edit/search-and-recolor"
        case .searchAndReplace:
            return "https://api.stability.ai/v2beta/stable-image/edit/search-and-replace"
        case .removeBackground:
            return "https://api.stability.ai/v2beta/stable-image/edit/remove-background"
        case .structure:
            return "https://api.stability.ai/v2beta/stable-image/control/structure"
        case .startVideoGeneration:
            return "https://api.stability.ai/v2beta/image-to-video"
        }
    }
}
