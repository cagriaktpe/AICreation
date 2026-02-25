//
//  LabAIEndpoints.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 20.04.2025.
//

import Foundation

enum AILabToolsEndpoints {
    case aiAnimeGenerator
    case asyncTaskResult(taskId: String)
    case ageGenderGenerator
    case facialExpressionGenerator
    case faceSwapGenerator
    case imageToVideo
    
    var url: String {
        switch self {
        case .aiAnimeGenerator:
            return "https://www.ailabapi.com/api/image/effects/ai-anime-generator"
        case .asyncTaskResult(let taskId):
            return "https://www.ailabapi.com/api/common/query-async-task-result?task_id=\(taskId)"
        case .ageGenderGenerator:
            return "https://www.ailabapi.com/api/portrait/effects/face-attribute-editing"
        case .facialExpressionGenerator:
            return "https://www.ailabapi.com/api/portrait/effects/emotion-editor"
        case .faceSwapGenerator:
            return "https://www.ailabapi.com/api/portrait/effects/face-fusion"
        case .imageToVideo:
            return "https://www.ailabapi.com/api/portrait/effects/live-photo"
        }
    }
}
