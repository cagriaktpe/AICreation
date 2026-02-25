//
//  CartoonGeneratorViewModel.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 20.04.2025.
//

import SwiftUI
import PhotosUI

final class CartoonGeneratorViewModel: ObservableObject {
    
    @Published private(set) var selectedImage: UIImage? = nil
    @Published var imageSelection: PhotosPickerItem? = nil {
        didSet { setImage(from: imageSelection) }
    }
    @Published var resultImageURL: String? = nil
    @Published var resultImage: UIImage? = nil
    @Published var returnedTaskId: String = ""
    @Published var showResultSheet = false
    @Published var isImageFetched: Bool = false
    @Published var selectedStyle: CartoonStyle = .vintageComic
    
    @Published var isLoading: Bool = false
    @Published var error: CustomError? = nil
    @Published var showErrorAlert: Bool = false
    @Published var isSuccessful: Bool = false
    
    let labImageEffectsService = LabImageEffectsService.shared
    let labResultService = LabAsyncResultService.shared
    let imageDownloadService = ImageDownloadService.shared
    
    func useCartoonGenerator() {
        guard let image = selectedImage else {
            error = .customError("No image selected")
            showErrorAlert = true
            return
        }
        
        isLoading = true
        
        labImageEffectsService.useCartoonGenerator(image: image, styleIndex: String(selectedStyle.index)) { result in
            DispatchQueue.main.async {
                switch result {
                case .success(let taskId):
                    self.returnedTaskId = taskId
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
        guard !returnedTaskId.isEmpty else { return }
                    
        labResultService.getResult(id: returnedTaskId) { result in
            DispatchQueue.main.async {
                switch result {
                case .success(let imageURL):
                    self.resultImageURL = imageURL
                    self.downloadImage()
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
    
    func downloadImage() {
        guard let imageURLString = resultImageURL,
              let imageURL = URL(string: imageURLString) else {
            error = .customError("Invalid image URL")
            showErrorAlert = true
            return
        }
        
        imageDownloadService.downloadImage(from: imageURL) { result in
            DispatchQueue.main.async {
                self.isLoading = false
                switch result {
                case .success(let image):
                    self.resultImage = image
                    self.isImageFetched = true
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
    
    func resetData() {
        resultImageURL = nil
        resultImage = nil
        returnedTaskId = ""
        showResultSheet = false
        isImageFetched = false
        isLoading = false
        error = nil
        showErrorAlert = false
        isSuccessful = false
    }
}
