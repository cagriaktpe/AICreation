//
//  CustomImagePicker.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 20.04.2025.
//


import SwiftUI
import PhotosUI

struct CustomImagePicker<Content: View>: View {
    
    var content: Content
    var options: [ImageCropType]
    @Binding var show: Bool
    @Binding var croppedImage: UIImage?
    
    init(options: [ImageCropType], show: Binding<Bool>, croppedImage: Binding<UIImage?>, @ViewBuilder content: @escaping () -> Content) {
        self.content = content()
        self._show = show
        self._croppedImage = croppedImage
        self.options = options
    }
    
    @State private var photosItem: PhotosPickerItem? = nil
    @State private var selectedImage: UIImage?
    @State private var showDialog: Bool = false
    @State private var selectedCropType: ImageCropType = .square
    @State private var showCropView: Bool = false
    
    var body: some View {
        content
            .photosPicker(isPresented: $show, selection: $photosItem)
            .onChange(of: photosItem) { newValue in
                if let newValue {
                    Task {
                        if let data = try? await newValue.loadTransferable(type: Data.self) {
                            if let image = UIImage(data: data) {
                                await MainActor.run {
                                    selectedImage = image
                                    showCropView.toggle()
                                }
                            }
                        }
                    }
                }
            }
            .fullScreenCover(isPresented: $showCropView, onDismiss: {
                /// When exited clearing the old selected image
                selectedImage = nil
                photosItem = nil
            }) {
                ImageCropView(options: options, cropType: $selectedCropType, image: $selectedImage) { croppedImage, status in
                    if let croppedImage {
                        
                        switch selectedCropType {
                        case .square:
                            self.croppedImage = resizeImage(image: croppedImage, targetSize: CGSize(width: 768, height: 768))
                        case .portrait:
                            self.croppedImage = resizeImage(image: croppedImage, targetSize: CGSize(width: 576, height: 1024))
                        case .landscape:
                            self.croppedImage = resizeImage(image: croppedImage, targetSize: CGSize(width: 1024, height: 576))
                        default:
                            self.croppedImage = croppedImage
                        
                        }
                    }
                }
            }
            .onAppear {
                selectedCropType = options.last ?? .square
            }
    }
    
    func resizeImage(image: UIImage, targetSize: CGSize) -> UIImage {
        let size = image.size
        
        let widthRatio  = targetSize.width  / size.width
        let heightRatio = targetSize.height / size.height
        
        // Determine what ratio to use to resize the image
        let newSize: CGSize
        if(widthRatio > heightRatio) {
            newSize = CGSize(width: size.width * heightRatio, height: size.height * heightRatio)
        } else {
            newSize = CGSize(width: size.width * widthRatio,  height: size.height * widthRatio)
        }
        
        // Resize the image
        UIGraphicsBeginImageContextWithOptions(newSize, false, 1.0)
        image.draw(in: CGRect(origin: .zero, size: newSize))
        let newImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        
        return newImage!
    }
}
