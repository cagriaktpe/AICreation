//
//  LabAsyncResultService.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 24.04.2025.
//

import SwiftUI

final class LabAsyncResultService {
    
    private var sslPinningManager: SSLPinningManager
    
    static let shared = LabAsyncResultService()
    
    private init() {
        self.sslPinningManager = SSLPinningManager(certificateFilename: "api.lab.ai")
    }
    
    func getResult(id: String, completion: @escaping (Result<String?, CustomError>) -> Void) {
        
        var request = URLRequest(url: URL(string: AILabToolsEndpoints.asyncTaskResult(taskId: id).url)!)
        request.httpMethod = "GET"
        request.addValue("\(Constants.ailabApiKey)", forHTTPHeaderField: "ailabapi-api-key")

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
            
            guard let response = try? decoder.decode(LabAsyncTaskResult.self, from: data) else {
                completion(.failure(.customError("Failed to decode response")))
                return
            }
            
            if !response.errorDetail.message.isEmpty {
                completion(.failure(.customError(response.errorDetail.message)))
                return
            }
            
            if response.taskStatus != 2 {
                completion(.failure(.customError("Processing")))
            } else {
                if let url = response.data?.resultURL {
                    completion(.success(url))
                } else {
                    completion(.failure(.customError("Result URL is nil")))
                }
            }
            
        }.resume()

    }
}

// MARK: - HELPER FUNCTIONS
extension LabAsyncResultService {
    func loadCertificate() {
        self.sslPinningManager = SSLPinningManager(certificateFilename: "api.lab.ai")
    }
}

