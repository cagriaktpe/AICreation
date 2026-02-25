//
//  PromptResultViewModel.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 30.03.2025.
//

import SwiftUI

class PromptResultViewModel: ObservableObject {
    @Published var image: UIImage? = nil
    @Published var generatedImageModel: GeneratedImageModel?

    // MARK: - NETWORKING
    @Published var isLoading: Bool = false
    @Published var error: CustomError? = nil
    @Published var showErrorAlert: Bool = false
    @Published var isSuccessful: Bool = false
    
    @Published var prompt = ""
    @Published var selectedStyle: PhotoStyles = .noStyle
    @Published var selectedShape: PhotoShape = .square
    
    private let generateService = GenerateService.shared
    
    init(image: UIImage? = nil, generatedImageModel: GeneratedImageModel? = nil, prompt: String = "", selectedStyle: PhotoStyles = .noStyle, selectedShape: PhotoShape = .square) {
        self.image = image
        self.generatedImageModel = generatedImageModel
        self.prompt = prompt
        self.selectedStyle = selectedStyle
        self.selectedShape = selectedShape
    }
    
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
