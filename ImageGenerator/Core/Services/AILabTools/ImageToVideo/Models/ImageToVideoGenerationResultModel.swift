//
//  ImageToVideoGenerationResultModel.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 17.05.2025.
//

import Foundation

struct ImageToVideoGenerationResultModel: Codable {
    let errorCode: Int
    let data: ImageToVideoResult?
    let errorDetail: ErrorDetail
    
    enum CodingKeys: String, CodingKey {
        case errorCode = "error_code"
        case data
        case errorDetail = "error_detail"
    }
}

