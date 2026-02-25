//
//  AgeGenderGeneratorResponse.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 21.04.2025.
//

import Foundation

struct AILabGeneratorResponse: Codable {
    let errorCode: Int
    let result: AILabResult?
    let data: AILabResult?
    let errorDetail: ErrorDetail?
    
    enum CodingKeys: String, CodingKey {
        case errorCode = "error_code"
        case result, data
        case errorDetail = "error_detail"
    }
}

struct AILabResult: Codable {
    let image: String
}
