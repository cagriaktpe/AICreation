//
//  FastUpscaleResultViewModel.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 30.03.2025.
//

import SwiftUI

final class FastUpscaleResultViewModel: ObservableObject {
    
    @Published var image: UIImage? = nil
    
    // MARK: - NETWORKING
    @Published var isLoading: Bool = false
    @Published var error: CustomError? = nil
    @Published var showErrorAlert: Bool = false
    @Published var isSuccessful: Bool = false
    
    init(image: UIImage?) {
        self.image = image
    }
        
    private let upscaleService = UpscaleService.shared
    
    func generateAgain() {
        
        guard let image = image else {
            error = .customError("Image not found")
            showErrorAlert = true
            return
        }
        
        isLoading = true
        
        upscaleService.fastUpscale(image: image, outputFormat: "jpeg") { [weak self] result in
            guard let self = self else { return }
            switch result {
            case .success(let image):
                DispatchQueue.main.async {
                    self.image = image
                    self.isLoading = false
                    self.isSuccessful = true
                }
            case .failure(let error):
                DispatchQueue.main.async {
                    self.error = error
                    self.showErrorAlert = true
                    self.isLoading = false
                }
            }
        }
    }
}
