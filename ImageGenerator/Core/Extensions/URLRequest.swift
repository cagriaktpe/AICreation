//
//  URLRequest.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 22.03.2025.
//

import Foundation

extension URLRequest {
    func log() {
        print("🔵 REQUEST -> [\(httpMethod ?? "-")] \(self) 🔵")
        if let allHTTPHeaderFields = allHTTPHeaderFields {
            print("🔑 HEADERS \n \(allHTTPHeaderFields)")
        }
     
        // Log HTTP Body (JSON or Plain Text)
        if let body = httpBody {
            if let prettyJSON = body.prettyPrintedJSONString {
                print("🔻 BODY (Pretty JSON): \n\(prettyJSON) 🔺")
            } else if let plainText = String(data: body, encoding: .utf8) {
                print("🔻 BODY (Plain Text): \n\(plainText) 🔺")
            } else {
                print("🔻 BODY (Binary Data): \(body.count) bytes 🔺")
            }
        } else {
            print("⚠️ NO BODY ⚠️")
        }
        
        // Log HTTP Method Details
        if let httpMethod = httpMethod {
            print("🔄 HTTP METHOD: \(httpMethod)")
        } else {
            print("⚠️ HTTP METHOD NOT SPECIFIED ⚠️")
        }

        // Log URL Query Parameters (if any)
        if let queryItems = url?.query {
            print("🔍 QUERY PARAMETERS: \(queryItems)")
        } else {
            print("⚠️ NO QUERY PARAMETERS ⚠️")
        }
    }
}
