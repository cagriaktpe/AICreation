//
//  FaceExpressionGeneratorView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 29.04.2025.
//

import PhotosUI
import SwiftUI

struct FaceExpressionGeneratorView: View {
    
    @EnvironmentObject private var cloudKitVM: CloudKitViewModel
    
    @StateObject private var vm = FaceExpressionGeneratorViewModel()
    
    @State private var showCreditView = false
    
    let creditAmount = Constants.faceExpressionCreditAmount

    private var isIpad: Bool {
        UIDevice.current.userInterfaceIdiom == .pad
    }
    
    var body: some View {
        ZStack {
            content

            if vm.isLoading {
                LoadingView()
            }
        }
        .navigationTitle("Change Facial Expression")
        .navigationBarTitleDisplayMode(.inline)
        .disabled(vm.isLoading)
        .sheet(isPresented: $vm.showResultSheet) {
            NavigationStack {
                FaceExpressionGeneratorResultView(faceExpressionGeneratorVM: vm)
            }
        }
        .fullScreenCover(isPresented: $showCreditView) {
            NavigationStack {
                CreditView(isPresented: $showCreditView)
            }
        }
        .onReceive(vm.$isSuccessful) { value in
            if value {
                cloudKitVM.useCredit(amount: creditAmount)
                guard let image = vm.resultImage else { return }
                cloudKitVM.addImage(image: image, generatorType: GeneratorType.faceExpression.rawValue, database: .publicDatabase)
            }
        }
        .alert(isPresented: $vm.showErrorAlert, error: vm.error) {
            Button("OK", role: .cancel) {}
        }
    }
}

// MARK: - SUB VIEWS

extension FaceExpressionGeneratorView {
    var content: some View {
        ScrollView {
            VStack(spacing: 16) {
                imageSection
                    .padding(.horizontal)
                
                sliderSection
                
                buttonSection
                    .padding(.horizontal)
                    .padding(.top, 4)
            }
            .padding(.vertical)
        }
    }
    
    var imageSection: some View {
        VStack(spacing: 8) {
            Text("Select an Image")
                .modifier(HeaderModifier())
            
            PhotosPicker(selection: $vm.imageSelection, matching: .images) {
                if let image = vm.selectedImage {
                    VStack(spacing: 8) {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFit()
                            .overlay(alignment: .bottomTrailing) {
                                Image(systemName: "photo.on.rectangle.angled")
                                    .font(.title)
                                    .padding()
                            }
                    }
                } else {
                    VStack(spacing: 8) {
                        Image(systemName: "photo.badge.plus")
                            .resizable()
                            .scaledToFit()
                            .frame(height: isIpad ? 300 : 140)
                    }
                    .frame(height: isIpad ? 300 : 240)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical)
                    .background(Color(UIColor.secondarySystemBackground))
                    .cornerRadius(10)
                }
            }
            
            Text("Ensure the face is clearly visible in your image. The more visible the face, the better the results.")
                .modifier(SubheadlineModifier())
        }
    }
    
    var sliderSection: some View {
        VStack(spacing: 8) {
            Text("Select a Expression")
                .modifier(HeaderModifier())
                .padding(.leading)

            FaceExpressionStyleView(selectedStyle: $vm.selectedStyle)
        }
    }

    var buttonSection: some View {
        Button(action: handleGenerate) {
            HStack {
                Text("Generate")

                HStack(spacing: 4) {
                    Image("coin")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 16, height: 16)
                        .foregroundStyle(.white)
                        .font(.headline)

                    Text("\(creditAmount)")
                }
            }
            .modifier(GenerateButtonTextModifier())
        }
    }
}

// MARK: FUNCTIONS

extension FaceExpressionGeneratorView {
    func handleGenerate() {
        let hasEnoughCredits = cloudKitVM.hasEnoughCredits(amount: creditAmount)
        
        if hasEnoughCredits {
            vm.useFacialExpressionGenerator()
        } else {
            showCreditView = true
        }
    }
}

#Preview {
    NavigationStack {
        FaceExpressionGeneratorView()
    }
}
