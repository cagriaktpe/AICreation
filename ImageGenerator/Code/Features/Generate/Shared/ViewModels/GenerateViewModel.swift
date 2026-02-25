//
//  GenerateViewModel.swift
//  ImageGenerator
//
//  Created by Samet Çağrı Aktepe on 23.09.2024.
//

import SwiftUI

@MainActor
final class GenerateViewModel: ObservableObject {
    @Published var image: UIImage? = nil
    
    @Published var isLoading: Bool = false
    @Published var error: CustomError? = nil
    @Published var showErrorAlert: Bool = false
    @Published var isSuccessful: Bool = false
    
    @Published var generatedImageModel: GeneratedImageModel?
    
    @Published var prompt = ""
    @Published var selectedStyle: PhotoStyles = .noStyle
    @Published var selectedShape: PhotoShape = .square

    private let generateService = GenerateService.shared
    
    func generateWithPrompt() {
        isLoading = true
        
        generateService.generate(with: prompt, style: selectedStyle.rawValue, shape: selectedShape.rawValue) { [weak self] result in
            guard let self = self else { return }
            switch result {
            case .success(let image):
                DispatchQueue.main.async {
                    self.image = image
                    
                    if let image = image {
                        self.generatedImageModel = GeneratedImageModel(image: image)
                        self.isSuccessful = true
                    }
                }
            case .failure(let error):
                DispatchQueue.main.async {
                    self.error = error
                    self.showErrorAlert = true
                }
            }
            
            DispatchQueue.main.async {
                self.isLoading = false
            }
        }
    }
}
