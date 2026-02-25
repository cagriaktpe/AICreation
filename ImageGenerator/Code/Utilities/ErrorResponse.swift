//
//  ErrorResponse.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 9.03.2025.
//

import Foundation

struct ErrorResponse: Codable, LocalizedError {
    let id: String
    let name: String
    let errors: [String]
    
    var errorDescription: String? {
        return errors.joined(separator: "\n")
    }
}
