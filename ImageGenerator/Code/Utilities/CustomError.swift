//
//  CustomError.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 9.03.2025.
//

import Foundation

enum CustomError: LocalizedError {
    case customError(String)

    var errorDescription: String? {
        switch self {
        case .customError(let message):
            return message
        }
    }
}
