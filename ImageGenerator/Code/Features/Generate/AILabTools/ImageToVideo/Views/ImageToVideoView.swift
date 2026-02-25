//
//  ImageToVideoView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 18.04.2025.
//

import PhotosUI
import SwiftUI

struct ImageToVideoView: View {
    @EnvironmentObject private var cloudKitVM: CloudKitViewModel

    @StateObject private var vm = ImageToVideoViewModel()

    @State private var showCreditView = false

    private var isIpad: Bool {
        UIDevice.current.userInterfaceIdiom == .pad
    }

    let creditAmount = Constants.imageToVideoCreditAmount

    var body: some View {
        ZStack {
            content

            if vm.isLoading {
                LoadingView()
            }
        }
        .navigationTitle("Image to Video")
        .navigationBarTitleDisplayMode(.inline)
        .disabled(vm.isLoading)
        .fullScreenCover(isPresented: $showCreditView) {
            NavigationStack {
                CreditView(isPresented: $showCreditView)
            }
        }
        .sheet(isPresented: $vm.showResultSheet) {
            NavigationStack {
                ImageToVideoResultView(path: vm.resultPath ?? URL(fileURLWithPath: ""))
            }
        }
        .onReceive(vm.$isSuccessful) { value in
            if value {
                cloudKitVM.useCredit(amount: creditAmount)
                cloudKitVM.addVideo(videoPath: vm.resultPath?.absoluteString ?? "", generatorType: GeneratorType.imageToVideo.rawValue, database: .privateDatabase)
            }
        }
        .alert(isPresented: $vm.showErrorAlert, error: vm.error) {
            Button("OK", role: .cancel) {}
        }
    }
}

// MARK: - SUB VIEWS

extension ImageToVideoView {
    var content: some View {
        ScrollView {
            VStack(spacing: 16) {
                imageSection
                buttonSection
            }
            .padding()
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
            
            Text("Turning images into videos might take a moment, so please hang tight!")
                .modifier(FootnoteModifier())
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

extension ImageToVideoView {
    func handleGenerate() {
        let hasEnoughCredits = cloudKitVM.hasEnoughCredits(amount: creditAmount)

        if hasEnoughCredits {
            vm.useImageToVideoGenerator()
        } else {
            showCreditView = true
        }
    }
}

#Preview {
    NavigationStack {
        ImageToVideoView()
    }
}
