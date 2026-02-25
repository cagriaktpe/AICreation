//
//  UpscaleService.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 9.03.2025.
//

import SwiftUI

struct CreativeUpscaleResponse: Codable {
    let id: String
}

final class UpscaleService {
    
    private var sslPinningManager: SSLPinningManager
    
    static let shared = UpscaleService()
    
    private init() {
        self.sslPinningManager = SSLPinningManager(certificateFilename: "api.stability.ai")
    }
    
    func fastUpscale(image: UIImage, outputFormat: String, completion: @escaping (Result<UIImage, CustomError>) -> Void) {
        var request = URLRequest(url: URL(string: StabilityAIEndpoints.fastUpscale.url)!)
        request.httpMethod = "POST"
        request.setValue("Bearer \(Constants.stabilityApiKey)", forHTTPHeaderField: "Authorization")
        request.setValue("image/*", forHTTPHeaderField: "Accept")
        
        let boundary = UUID().uuidString
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        
        guard let media = Media(withImage: image, forKey: "image") else {
            completion(.failure(.customError("Failed to convert image to data")))
            return
        }
        
        let params = [
            "output_format": outputFormat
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
    
    func creativeUpscale(image: UIImage, outputFormat: String, prompt: String, completion: @escaping (Result<String, CustomError>) -> Void) {
        var request = URLRequest(url: URL(string: StabilityAIEndpoints.creativeUpscale.url)!)
        request.httpMethod = "POST"
        request.setValue("Bearer \(Constants.stabilityApiKey)", forHTTPHeaderField: "Authorization")
        request.setValue("image/*", forHTTPHeaderField: "Accept")
        
        let boundary = UUID().uuidString
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        
        guard let media = Media(withImage: image, forKey: "image") else {
            completion(.failure(.customError("Failed to convert image to data")))
            return
        }
        
        let params = [
            "output_format": outputFormat,
            "prompt": prompt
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
            
            if let response = try? JSONDecoder().decode(CreativeUpscaleResponse.self, from: data) {
                completion(.success(response.id))
            } else {
                completion(.failure(.customError("Failed to decode response")))
            }
            
        }.resume()
    }
        
    func loadCertificate() {
        self.sslPinningManager = SSLPinningManager(certificateFilename: "api.stability.ai")
    }
}

