//
//  ImageToVideoService.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 18.04.2025.
//


import SwiftUI


final class ImageToVideoService {
    
    private var sslPinningManager: SSLPinningManager
    
    static let shared = ImageToVideoService()
    
    private init() {
        self.sslPinningManager = SSLPinningManager(certificateFilename: "api.lab.ai")
    }
    
    func useImageToVideoGenerator(image: UIImage, completion: @escaping (Result<String, CustomError>) -> Void) {
        var request = URLRequest(url: URL(string: AILabToolsEndpoints.imageToVideo.url)!)
        request.httpMethod = "POST"
        request.setValue("\(Constants.ailabApiKey)", forHTTPHeaderField: "ailabapi-api-key")
        request.setValue("image/*", forHTTPHeaderField: "Accept")
        
        let boundary = UUID().uuidString
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        
        guard let media = Media(withImage: image, forKey: "image_target") else {
            completion(.failure(.customError("Failed to convert image to data")))
            return
        }
        
        let params: Parameters = [
            "type": "1",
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
            
            guard let response = try? decoder.decode(ImageToVideoGenerationResultModel.self, from: data) else {
                completion(.failure(.customError("Failed to decode response")))
                return
            }
            
            if !response.errorDetail.message.isEmpty {
                completion(.failure(.customError(response.errorDetail.message)))
                return
            }
            
            guard let videoData = response.data?.video else {
                completion(.failure(.customError("No video found")))
                return
            }
            
            completion(.success(videoData))
        }.resume()
    }
            
    func loadCertificate() {
        self.sslPinningManager = SSLPinningManager(certificateFilename: "api.lab.ai")
    }
}

