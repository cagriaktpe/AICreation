//
//  FastUpscaleViewModel.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 16.03.2025.
//

import SwiftUI
import PhotosUI

final class FastUpscaleViewModel: ObservableObject {
    @Published private(set) var selectedImage: UIImage? = nil
    @Published var imageSelection: PhotosPickerItem? = nil {
        didSet { setImage(from: imageSelection) }
    }
    @Published var resultImage: UIImage? = nil
    @Published var showResultSheet = false
    
    @Published var isLoading: Bool = false
    @Published var error: CustomError? = nil
    @Published var showErrorAlert: Bool = false
    @Published var isSuccessful: Bool = false
    
    let upscaleService = UpscaleService.shared
    
    private func setImage(from selection: PhotosPickerItem?) {
        guard let selection else { return }
        
        Task {
            do {
                let data = try await selection.loadTransferable(type: Data.self)
                guard let data, let uiImage = UIImage(data: data) else { throw URLError(.badServerResponse) }
                await MainActor.run {
                    selectedImage = uiImage
                }
            } catch {
                print(error)
            }
        }
    }
    
    func upscaleImage() {
        guard let image = selectedImage else {
            error = .customError("No image selected")
            showErrorAlert = true
            return
        }
        
        isLoading = true
        
        upscaleService.fastUpscale(image: image, outputFormat: "jpeg") { [weak self] result in
            guard let self = self else { return }
            switch result {
            case .success(let image):
                DispatchQueue.main.async {
                    self.resultImage = image
                    self.showResultSheet = true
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
