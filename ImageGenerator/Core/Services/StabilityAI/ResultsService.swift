//
//  ResultsService.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 30.03.2025.
//

import SwiftUI

final class ResultsService {
    
    private var sslPinningManager: SSLPinningManager
    
    static let shared = ResultsService()
    
    private init() {
        self.sslPinningManager = SSLPinningManager(certificateFilename: "api.stability.ai")
    }
    
    func getResult(id: String, completion: @escaping (Result<UIImage?, CustomError>) -> Void) {
        
        var request = URLRequest(url: URL(string: StabilityAIEndpoints.fetchResult(id: id).url)!)
        request.httpMethod = "GET"
        request.setValue("Bearer \(Constants.stabilityApiKey)", forHTTPHeaderField: "authorization")
        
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
            
            guard let httpResponse = response as? HTTPURLResponse else {
                print("Geçersiz yanıt")
                return
            }
            
            if httpResponse.statusCode == 202 {
                completion(.failure(.customError("Processing")))
                return
            }
            
            guard (200...299).contains(httpResponse.statusCode) else {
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
