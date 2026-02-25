//
//  GenerateService.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 8.03.2025.
//

import SwiftUI

final class GenerateService {
    
    private var sslPinningManager: SSLPinningManager

    static let shared = GenerateService()
    
    private init() {
        self.sslPinningManager = SSLPinningManager(certificateFilename: "api.stability.ai")
    }
            
    func generate(with prompt: String, style: String, shape: String, completion: @escaping (Result<UIImage?, CustomError>) -> Void) {
        var request = URLRequest(url: URL(string: StabilityAIEndpoints.generate.url)!)
        request.httpMethod = "POST"
        request.setValue("Bearer \(Constants.stabilityApiKey)", forHTTPHeaderField: "Authorization")
        request.setValue("image/*", forHTTPHeaderField: "Accept")

        let boundary = UUID().uuidString
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        
        var params = [
            "prompt": prompt,
            "aspect_ratio": shape
        ]
        
        if style != PhotoStyles.noStyle.rawValue {
            params["style_preset"] = style
        }

        let body = MultipartDataHelper.createDataBody(withParameters: params, boundary: boundary)

        request.httpBody = body
        
        let urlSession = URLSession(configuration: .default, delegate: sslPinningManager, delegateQueue: nil)

        urlSession.dataTask(with: request) { data, response, error in
            
            if let error = error {
                completion(.failure(.customError(error.localizedDescription)))
                return
            }
            
            guard let data = data else {
                completion(.failure(.customError("No data")))
                return
            }
            
            guard let httpResponse = response as? HTTPURLResponse, (200...299).contains(httpResponse.statusCode) else {
                let encoder = JSONDecoder()
                let error = try? encoder.decode(ErrorResponse.self, from: data)
                
                if let error = error {
                    completion(.failure(.customError(error.errorDescription ?? "Unknown error occurred")))
                } else {
                    completion(.failure(.customError("Unknown error occurred")))
                }
                return
            }
            
            if let image = UIImage(data: data) {
                completion(.success(image))
            } else {
                completion(.failure(.customError("Failed to convert data to image")))
            }
            
        }.resume()
    }
    
    func loadCertificate() {
        self.sslPinningManager = SSLPinningManager(certificateFilename: "api.stability.ai")
    }
}
