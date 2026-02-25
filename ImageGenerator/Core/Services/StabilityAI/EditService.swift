//
//  EditService.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 1.04.2025.
//

import SwiftUI

final class EditService {
    
    private var sslPinningManager: SSLPinningManager
    
    static let shared = EditService()
    
    private init() {
        self.sslPinningManager = SSLPinningManager(certificateFilename: "api.stability.ai")
    }

    func searchAndRecolor(image: UIImage, outputFormat: String, prompt: String, selectPrompt: String, completion: @escaping (Result<UIImage, CustomError>) -> Void) {
        var request = URLRequest(url: URL(string: StabilityAIEndpoints.searchAndRecolor.url)!)
        request.httpMethod = "POST"
        request.addValue("Bearer \(Constants.stabilityApiKey)", forHTTPHeaderField: "Authorization")
        request.setValue("image/*", forHTTPHeaderField: "Accept")

        let boundary = UUID().uuidString
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        
        let parameters = [
            "prompt": prompt,
            "select_prompt": selectPrompt,
            "output_format": outputFormat
        ]
        
        guard let media = Media(withImage: image, forKey: "image") else {
            completion(.failure(.customError("Failed to create media")))
            return
        }
        
        let body = MultipartDataHelper.createDataBody(withParameters: parameters, media: [media], boundary: boundary)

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
    
    func searchAndReplace(image: UIImage, outputFormat: String, prompt: String, searchPrompt: String, completion: @escaping (Result<UIImage, CustomError>) -> Void) {
        var request = URLRequest(url: URL(string: StabilityAIEndpoints.searchAndReplace.url)!)
        request.httpMethod = "POST"
        request.addValue("Bearer \(Constants.stabilityApiKey)", forHTTPHeaderField: "Authorization")
        request.setValue("image/*", forHTTPHeaderField: "Accept")

        let boundary = UUID().uuidString
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        
        let parameters = [
            "prompt": prompt,
            "search_prompt": searchPrompt,
            "output_format": outputFormat
        ]
        
        guard let media = Media(withImage: image, forKey: "image") else {
            completion(.failure(.customError("Failed to create media")))
            return
        }
        
        let body = MultipartDataHelper.createDataBody(withParameters: parameters, media: [media], boundary: boundary)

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
    
    func removeBackground(image: UIImage, outputFormat: String, completion: @escaping (Result<UIImage, CustomError>) -> Void) {
        var request = URLRequest(url: URL(string: StabilityAIEndpoints.removeBackground.url)!)
        request.httpMethod = "POST"
        request.addValue("Bearer \(Constants.stabilityApiKey)", forHTTPHeaderField: "Authorization")
        request.setValue("image/*", forHTTPHeaderField: "Accept")

        let boundary = UUID().uuidString
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        
        let parameters = [
            "output_format": outputFormat
        ]
        
        guard let media = Media(withImage: image, forKey: "image") else {
            completion(.failure(.customError("Failed to create media")))
            return
        }
        
        let body = MultipartDataHelper.createDataBody(withParameters: parameters, media: [media], boundary: boundary)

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
    
    func loadCertificate() {
        self.sslPinningManager = SSLPinningManager(certificateFilename: "api.stability.ai")
    }
}
