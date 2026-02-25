//
//  CreativeUpscaleViewModel.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 31.03.2025.
//

import SwiftUI
import PhotosUI

final class CreativeUpscaleViewModel: ObservableObject {
    
    @Published var generatedId: String = ""
    @Published private(set) var selectedImage: UIImage? = nil
    @Published var imageSelection: PhotosPickerItem? = nil {
        didSet { setImage(from: imageSelection) }
    }
    @Published var resultImage: UIImage? = nil
    @Published var prompt: String = ""
    @Published var showResultSheet = false
    
    @Published var isLoading: Bool = false
    @Published var error: CustomError? = nil
    @Published var showErrorAlert: Bool = false
    @Published var isSuccessful: Bool = false
    @Published var isImageFetched: Bool = false
        
    let upscaleService = UpscaleService.shared
    let resultsService = ResultsService.shared
    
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
        
        upscaleService.creativeUpscale(image: image, outputFormat: "jpeg", prompt: prompt) { [weak self] result in
            guard let self = self else { return }
            DispatchQueue.main.async {
                switch result {
                case .success(let id):
                    print("Generated ID: \(id)")
                    self.generatedId = id
                    self.isSuccessful = true
                case .failure(let error):
                    self.error = error
                    self.showErrorAlert = true
                    self.isLoading = false
                }
            }
        }
    }
    
    func fetchResult() {
        guard !generatedId.isEmpty else { return }
                    
        resultsService.getResult(id: generatedId) { result in
            DispatchQueue.main.async {
                switch result {
                case .success(let image):
                    self.resultImage = image
                    self.isImageFetched = true
                    self.showResultSheet = true
                    self.isLoading = false
                case .failure(let error):
                    if error.errorDescription == "Processing" {
                        return
                    }
                    self.error = error
                    self.showErrorAlert = true
                    self.isLoading = false
                }
            }
        }
    }
}
