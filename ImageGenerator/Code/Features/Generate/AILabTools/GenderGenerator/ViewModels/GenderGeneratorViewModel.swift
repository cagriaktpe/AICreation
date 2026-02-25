//
//  GenderGeneratorViewModel.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 21.04.2025.
//

import SwiftUI
import PhotosUI

final class GenderGeneratorViewModel: ObservableObject {
    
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
    @Published var selectedStyle: GenderType = .male
    
    let actionType = AgeGenderActionType.v2Gender
    
    let service = LabPortraitEditingService.shared
    
    func useGenderGenerator() {
        guard let image = selectedImage else {
            error = .customError("No image selected")
            showErrorAlert = true
            return
        }
        
        isLoading = true
        
        service.useAgeGenderGenerator(image: image, actionType: actionType, target: String(selectedStyle.index)) { result in
            DispatchQueue.main.async {
                self.isLoading = false
                switch result {
                case .success(let image):
                    self.resultImage = image
                    self.showResultSheet = true
                    self.isSuccessful = true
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
