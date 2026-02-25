//
//  ImageDownloadService.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 20.04.2025.
//

import SwiftUI

final class ImageDownloadService {
        
    static let shared = ImageDownloadService()
  
    func downloadImage(from url: URL, completion: @escaping (Result<UIImage?, CustomError>) -> Void) {
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(.customError(error.localizedDescription)))
                return
            }
            
            guard let data = data, let image = UIImage(data: data) else {
                completion(.failure(.customError("Failed to convert data to image")))
                return
            }
            
            DispatchQueue.main.async {
                completion(.success(image))
            }
        }
        
        task.resume()
    }
}
