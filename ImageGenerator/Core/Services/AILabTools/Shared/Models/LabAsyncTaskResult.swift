//
//  LabAsyncTaskResult.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 20.04.2025.
//


import Foundation

struct LabAsyncTaskResult: Codable {
    let errorDetail: ErrorDetail
    let taskStatus: Int
    let data: DataClass?

    enum CodingKeys: String, CodingKey {
        case errorDetail = "error_detail"
        case taskStatus = "task_status"
        case data
    }
}

struct DataClass: Codable {
    let resultURL: String

    enum CodingKeys: String, CodingKey {
        case resultURL = "result_url"
    }
}
