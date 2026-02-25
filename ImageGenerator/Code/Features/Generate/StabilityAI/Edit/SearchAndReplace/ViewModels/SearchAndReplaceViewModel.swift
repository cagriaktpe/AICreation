//
//  SearchAndReplaceViewModel.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 3.04.2025.
//

import SwiftUI
import PhotosUI

final class SearchAndReplaceViewModel: ObservableObject {
    
    @Published private(set) var selectedImage: UIImage? = nil
    @Published var imageSelection: PhotosPickerItem? = nil {
        didSet { setImage(from: imageSelection) }
    }
    @Published var resultImage: UIImage? = nil
    @Published var prompt: String = ""
    @Published var searchPrompt: String = ""
    @Published var showResultSheet = false
    
    // MARK: - NETWORKING
    @Published var isLoading: Bool = false
    @Published var error: CustomError? = nil
    @Published var showErrorAlert: Bool = false
    @Published var isSuccessful: Bool = false
    
    private let editService = EditService.shared
    
    func searchAndReplace() {
        guard let image = selectedImage else {
            error = .customError("No image selected")
            showErrorAlert = true
            return
        }
        
        isLoading = true
        
        editService.searchAndReplace(image: image, outputFormat: "jpeg", prompt: prompt, searchPrompt: searchPrompt) { [weak self] result in
            guard let self = self else { return }
            
            DispatchQueue.main.async {
                self.isLoading = false
                switch result {
                case .success(let image):
                    self.resultImage = image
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
