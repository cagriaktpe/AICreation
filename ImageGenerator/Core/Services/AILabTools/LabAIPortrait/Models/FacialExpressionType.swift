//
//  FacialExpressionType.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 28.04.2025.
//

import SwiftUI

enum FacialExpressionType: String, CaseIterable {
    case smile = "Smile"
    case coolPose = "Cool Pose"
    case sad = "Sad"
    case forcedSmile = "Forced Smile"
    case openingEyes = "Opening Eyes"
    
    var serviceChoice: String {
        switch self {
        case .smile:
            return "13"
        case .coolPose:
            return "14"
        case .sad:
            return "15"
        case .forcedSmile:
            return "16"
        case .openingEyes:
            return "100"
        }
    }
    
    var index: Int {
        switch self {
        case .smile:
            return 0
        case .coolPose:
            return 1
        case .sad:
            return 2
        case .forcedSmile:
            return 3
        case .openingEyes:
            return 4
        }
    }
    
    var image: Image {
        switch self {
        case .smile:
            return Image("face-smile")
        case .coolPose:
            return Image("face-cool-pose")
        case .sad:
            return Image("face-sad")
        case .forcedSmile:
            return Image("face-forced-smile")
        case .openingEyes:
            return Image("face-opening-eyes")
        }
    }
}
