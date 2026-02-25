//
//  FaceSwapGeneratorView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 9.05.2025.
//

import PhotosUI
import SwiftUI

struct FaceSwapGeneratorView: View {
    @EnvironmentObject private var cloudKitVM: CloudKitViewModel

    @StateObject private var vm = FaceSwapGeneratorViewModel()

    @State private var showCreditView = false
    @State private var presentFaceSwapGuideSheet = false

    let creditAmount = Constants.faceSwapCreditAmount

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
        .navigationTitle("Face Swap")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button(action: {
                    presentFaceSwapGuideSheet.toggle()
                }) {
                    Image(systemName: "questionmark.circle")
                        .font(.headline)
                }
            }
        }
        .sheet(isPresented: $presentFaceSwapGuideSheet) {
            NavigationStack {
                FaceSwapGuideView()
            }
            .presentationDetents([.medium])
            .presentationDragIndicator(.visible)
        }
        .disabled(vm.isLoading)
        .sheet(isPresented: $vm.showResultSheet) {
            NavigationStack {
                FaceSwapResultView(faceSwapGeneratorVM: vm)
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
                cloudKitVM.addImage(image: image, generatorType: GeneratorType.faceSwap.rawValue, database: .publicDatabase)
            }
        }
        .alert(isPresented: $vm.showErrorAlert, error: vm.error) {
            Button("OK", role: .cancel) {}
        }
    }
}

// MARK: - SUB VIEWS

extension FaceSwapGeneratorView {
    var content: some View {
        ScrollView {
            VStack(spacing: 16) {
                templateImageSection
                targetImageSection
                buttonSection
            }
            .padding()
        }
    }

    var templateImageSection: some View {
        VStack(spacing: 8) {
            Text("Select an Template Image")
                .modifier(HeaderModifier())

            PhotosPicker(selection: $vm.imageTemplateSelection, matching: .images) {
                if let image = vm.templateImage {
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
                    .overlay(alignment: .bottom) {
                        VStack(spacing: 4) {
                            Image(systemName: "face.dashed")
                                .font(.title)

                            Text("New image will use this face")
                                .font(.caption)
                                .bold()
                        }
                        .padding(.bottom)
                    }
                }
            }
        }
    }

    var targetImageSection: some View {
        VStack(spacing: 8) {
            Text("Select an Target Image")
                .modifier(HeaderModifier())

            PhotosPicker(selection: $vm.imageTargetSelection, matching: .images) {
                if let image = vm.targetImage {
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
        }
    }

    var buttonSection: some View {
        Button(action: handleUpscale) {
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

extension FaceSwapGeneratorView {
    func handleUpscale() {
        let hasEnoughCredits = cloudKitVM.hasEnoughCredits(amount: creditAmount)

        if hasEnoughCredits {
            vm.useFaceSwap()
        } else {
            showCreditView = true
        }
    }
}

#Preview {
    NavigationStack {
        FaceSwapGeneratorView()
    }
}
