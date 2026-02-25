//
//  ImageToVideoViewModel.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 18.04.2025.
//

import SwiftUI
import PhotosUI

final class ImageToVideoViewModel: ObservableObject {
    
    @Published private(set) var selectedImage: UIImage? = nil
    @Published var imageSelection: PhotosPickerItem? = nil {
        didSet { setImage(from: imageSelection) }
    }
    @Published var resultPath: URL? = nil
    @Published var showResultSheet = false
    
    @Published var isLoading: Bool = false
    @Published var error: CustomError? = nil
    @Published var showErrorAlert: Bool = false
    @Published var isSuccessful: Bool = false
    
    let imageToVideoService = ImageToVideoService.shared
    
    func useImageToVideoGenerator() {
        guard let image = selectedImage else {
            error = .customError("No image selected")
            showErrorAlert = true
            return
        }
        
        isLoading = true
        
        imageToVideoService.useImageToVideoGenerator(image: image) { [weak self] result in
            guard let self = self else { return }
            DispatchQueue.main.async {
                self.isLoading = false
                switch result {
                case .success(let videoData):
                    guard let videoData = Data(base64Encoded: videoData) else {
                        self.error = .customError("Failed to convert base64 to video data")
                        self.showErrorAlert = true
                        return
                    }
                    
                    self.resultPath = VideoHelper.shared.saveVideoData(data: videoData, name: UUID().uuidString)
                    self.isSuccessful = true
                    self.showResultSheet = true
                case .failure(let error):
                    self.error = error
                    self.showErrorAlert = true
                }
            }
        }
    }
    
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
}
