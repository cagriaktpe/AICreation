//
//  PortraitEffectsService.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 21.04.2025.
//

import SwiftUI

final class LabPortraitEditingService {
    
    private var sslPinningManager: SSLPinningManager
    
    static let shared = LabPortraitEditingService()
    
    private init() {
        self.sslPinningManager = SSLPinningManager(certificateFilename: "api.lab.ai")
    }
    
    func useAgeGenderGenerator(image: UIImage, actionType: AgeGenderActionType, target: String, completion: @escaping (Result<UIImage, CustomError>) -> Void) {
        var request = URLRequest(url: URL(string: AILabToolsEndpoints.ageGenderGenerator.url)!)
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
            "action_type": actionType.rawValue,
            "target": target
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
            
            guard let response = try? decoder.decode(AILabGeneratorResponse.self, from: data) else {
                completion(.failure(.customError("Failed to decode response")))
                return
            }
            
            if let errorMessage = response.errorDetail?.message,
               !errorMessage.isEmpty {
                completion(.failure(.customError(errorMessage)))
                return
            }
            
            guard let base64ImageData = response.result?.image else {
                completion(.failure(.customError("Some error occurred")))
                return
            }
            
            guard let imageData = Data(base64Encoded: base64ImageData) else {
                completion(.failure(.customError("Failed to decode image data")))
                return
            }
            
            guard let image = UIImage(data: imageData) else {
                completion(.failure(.customError("Failed to convert data to image")))
                return
            }
            
            DispatchQueue.main.async {
                completion(.success(image))
            }
            
        }.resume()
    }
    
    func useFacialExpressionsGenerator(image: UIImage, facialExpressionType: FacialExpressionType, completion: @escaping (Result<UIImage, CustomError>) -> Void) {
        var request = URLRequest(url: URL(string: AILabToolsEndpoints.facialExpressionGenerator.url)!)
        request.httpMethod = "POST"
        request.addValue("\(Constants.ailabApiKey)", forHTTPHeaderField: "ailabapi-api-key")
        request.setValue("image/*", forHTTPHeaderField: "Accept")
        
        let boundary = UUID().uuidString
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        
        guard let media = Media(withImage: image, forKey: "image_target") else {
            completion(.failure(.customError("Failed to create media")))
            return
        }
        
        let params = [
            "service_choice": facialExpressionType.serviceChoice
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
            
            guard let response = try? decoder.decode(AILabGeneratorResponse.self, from: data) else {
                completion(.failure(.customError("Failed to decode response")))
                return
            }
            
            if let errorMessage = response.errorDetail?.message,
               !errorMessage.isEmpty {
                completion(.failure(.customError(errorMessage)))
                return
            }
            
            guard let base64ImageData = response.data?.image else {
                completion(.failure(.customError("Some error occurred")))
                return
            }
            
            guard let imageData = Data(base64Encoded: base64ImageData) else {
                completion(.failure(.customError("Failed to decode image data")))
                return
            }
            
            guard let image = UIImage(data: imageData) else {
                completion(.failure(.customError("Failed to convert data to image")))
                return
            }
            
            DispatchQueue.main.async {
                completion(.success(image))
            }
            
        }.resume()
    }
}


// MARK: - HELPER FUNCTIONS
extension LabPortraitEditingService {
    
    func loadCertificate() {
        self.sslPinningManager = SSLPinningManager(certificateFilename: "api.lab.ai")
    }
}
