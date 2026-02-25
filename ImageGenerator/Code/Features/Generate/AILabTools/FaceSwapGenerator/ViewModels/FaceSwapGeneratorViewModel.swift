//
//  FaceSwapGeneratorViewModel.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 9.05.2025.
//

import SwiftUI
import PhotosUI

final class FaceSwapGeneratorViewModel: ObservableObject {
    
    @Published private(set) var templateImage: UIImage? = nil
    @Published private(set) var targetImage: UIImage? = nil
    @Published var imageTemplateSelection: PhotosPickerItem? = nil {
        didSet { setImage(from: imageTemplateSelection) }
    }
    @Published var imageTargetSelection: PhotosPickerItem? = nil {
        didSet { setImage(from: imageTargetSelection, isTemplate: false) }
    }
    @Published var resultImage: UIImage? = nil
    @Published var showResultSheet = false
    
    @Published var isLoading: Bool = false
    @Published var error: CustomError? = nil
    @Published var showErrorAlert: Bool = false
    @Published var isSuccessful: Bool = false
        
    let service = FaceSwapService.shared
    
    func useFaceSwap() {
        guard let templateImage, let targetImage else {
            error = .customError("Please select both images")
            showErrorAlert = true
            return
        }
        
        isLoading = true
        
        service.useFaceSwap(templateImage: templateImage, targetImage: targetImage) { result in
            DispatchQueue.main.async {
                switch result {
                case .success(let image):
                    self.resultImage = image
                    self.isSuccessful = true
                    self.showResultSheet = true
                case .failure(let error):
                    self.error = error
                    self.showErrorAlert = true
                }
                
                self.isLoading = false
            }
        }
    }
    
    private func setImage(from selection: PhotosPickerItem?, isTemplate: Bool = true) {
        guard let selection else { return }
        
        Task {
            do {
                let data = try await selection.loadTransferable(type: Data.self)
                guard let data, let uiImage = UIImage(data: data) else { throw URLError(.badServerResponse) }
                await MainActor.run {
                    if isTemplate {
                        templateImage = uiImage
                    } else {
                        targetImage = uiImage
                    }
                }
            } catch {
                print(error)
            }
        }
    }
}
