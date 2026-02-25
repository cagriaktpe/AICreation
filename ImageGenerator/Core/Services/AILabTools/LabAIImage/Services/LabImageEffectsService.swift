//
//  LabImageEffectsService.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 20.04.2025.
//

import SwiftUI

final class LabImageEffectsService {
    
    private var sslPinningManager: SSLPinningManager
    
    static let shared = LabImageEffectsService()
    
    private init() {
        self.sslPinningManager = SSLPinningManager(certificateFilename: "api.lab.ai")
    }

    func useCartoonGenerator(image: UIImage, styleIndex: String, completion: @escaping (Result<String, CustomError>) -> Void) {
        var request = URLRequest(url: URL(string: AILabToolsEndpoints.aiAnimeGenerator.url)!)
        request.httpMethod = "POST"
        request.addValue("\(Constants.ailabApiKey)", forHTTPHeaderField: "ailabapi-api-key")
        request.setValue("image/*", forHTTPHeaderField: "Accept")

        let boundary = UUID().uuidString
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        
        guard let media = Media(withImage: image, forKey: "image") else {
            completion(.failure(.customError("Failed to create media")))
            return
        }
        
        let params = [
            "index": styleIndex
        ]
        
        let body = MultipartDataHelper.createDataBody(withParameters: params, media: [media], boundary: boundary)

        request.httpBody = body

        request.log()
        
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
            
            if let jsonString = String(data: data, encoding: .utf8) {
                print("Response JSON: \(jsonString)")
            }
            
            let decoder = JSONDecoder()
            
            guard let response = try? decoder.decode(CartoonGeneratorResponse.self, from: data) else {
                completion(.failure(.customError("Failed to decode response")))
                return
            }
            
            if !response.errorDetail.message.isEmpty {
                completion(.failure(.customError(response.errorDetail.message)))
                return
            }
            
            guard let taskID = response.taskID else {
                completion(.failure(.customError("Something went wrong")))
                return
            }
            
            completion(.success(taskID))
        }.resume()
    }
}

// MARK: - HELPER FUNCTIONS
extension LabImageEffectsService {
    func loadCertificate() {
        self.sslPinningManager = SSLPinningManager(certificateFilename: "api.lab.ai")
    }
}

