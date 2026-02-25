//
//  CartoonGeneratorResponse.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 20.04.2025.
//

import Foundation

// MARK: - CartoonGeneratorResponse
struct CartoonGeneratorResponse: Codable {
    let errorCode: Int
    let errorDetail: ErrorDetail
    let taskID: String?

    enum CodingKeys: String, CodingKey {
        case errorCode = "error_code"
        case errorDetail = "error_detail"
        case taskID = "task_id"
    }
}
