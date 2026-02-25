//
//  ErrorDetail.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 20.04.2025.
//

struct ErrorDetail: Codable {
    let statusCode: Int
    let code, codeMessage, message: String

    enum CodingKeys: String, CodingKey {
        case statusCode = "status_code"
        case code
        case codeMessage = "code_message"
        case message
    }
}
