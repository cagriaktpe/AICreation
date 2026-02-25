//
//  GenerateView.swift
//  ImageGenerator
//
//  Created by Samet Çağrı Aktepe on 14.09.2024.
//

import AVKit
import SwiftUI

struct GenerateView: View {
    @EnvironmentObject private var generateVM: GenerateViewModel
    @EnvironmentObject private var paywallViewModel: PaywallViewModel
    @EnvironmentObject private var cloudKitVM: CloudKitViewModel

    @State private var showProView = false
    @State private var showStoreView = false
    @State private var showCreditView = false
    
    @State private var showUpscaleCategoriesView = false
    @State private var showEditCategoriesView = false
    @State private var showImageToVideoView = false

    init() {
        UITextView.appearance().backgroundColor = .clear
    }

    var body: some View {
        ZStack {
            content

            if generateVM.isLoading {
                LoadingView()
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .navigationTitle("Generator")
        .toolbar { toolbarContent }
        .scrollDismissesKeyboard(.immediately)
        .disabled(generateVM.isLoading)
        .fullScreenCover(isPresented: $showStoreView) {
            NavigationStack {
                PaywallView(isPresented: $showStoreView)
            }
            .environmentObject(cloudKitVM)
        }
        .fullScreenCover(isPresented: $showProView) {
            NavigationStack {
                ProView(isPresented: $showProView)
            }
        }
        .fullScreenCover(isPresented: $showCreditView) {
            NavigationStack {
                CreditView(isPresented: $showCreditView)
            }
        }
        .sheet(item: $generateVM.generatedImageModel, onDismiss: {
            generateVM.prompt = ""
        }) { _ in
            NavigationStack {
                PromptResultView(generateVM: generateVM)
            }
        }
        .alert(isPresented: $generateVM.showErrorAlert, error: generateVM.error) {
            Button("OK", role: .cancel) {}
        }
        .navigationDestination(isPresented: $showUpscaleCategoriesView, destination: {
            UpscaleCategoriesView()
        })
        .navigationDestination(isPresented: $showEditCategoriesView, destination: {
            EditCategoriesView()
        })
        .navigationDestination(isPresented: $showImageToVideoView, destination: {
            ImageToVideoView()
        })
        .onReceive(generateVM.$isSuccessful) { value in
            if value {
                cloudKitVM.useCredit(amount: Constants.promptCreditAmount)
                guard let image = generateVM.image else { return }
                cloudKitVM.addImage(image: image, prompt: generateVM.prompt, style: generateVM.selectedStyle.rawValue, generatorType: GeneratorType.prompt.rawValue, database: .publicDatabase)
            }
        }
        .onTapGesture {
            hideKeyboard()
        }
    }
}

// MARK: - SUB VIEWS

extension GenerateView {
    var content: some View {
        ScrollView {
            VStack(spacing: 24) {
                promptToImageSection
                    .padding(.horizontal)
                
                specialGenerators
                
                coolGenerators
                    .padding(.horizontal)
            }
            .padding(.vertical)
        }
    }

    var promptToImageSection: some View {
        VStack {
            HStack {
                Text("Prompt")
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundStyle(.secondary)

                Spacer()

                Button(action: handleSuprizeMeButtonTapped) {
                    Text("Suprise Me")
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundStyle(Color.accentColor)
                }
            }

            TextField("What would you like to create today?", text: $generateVM.prompt, axis: .vertical)
                .lineLimit(3 ... 5)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(8)

            HStack {
                Picker("Type", selection: $generateVM.selectedStyle) {
                    ForEach(PhotoStyles.allCases, id: \.self) { style in
                        Text(style.rawValue)
                            .tag(style)
                    }
                }
                .pickerStyle(.menu)
                .background(Color(.systemGray6))
                .cornerRadius(8)

                Picker("Shape", selection: $generateVM.selectedShape) {
                    ForEach(PhotoShape.allCases, id: \.self) { shape in
                        Text(shape.getCustomText())
                            .tag(shape)
                    }
                }
                .pickerStyle(.menu)
                .background(Color(.systemGray6))
                .cornerRadius(8)

                Spacer()
            }

            Button(action: handleGeneratePrompt) {
                HStack {
                    Text("Generate")
                    
                    HStack(spacing: 4) {
                        Image("coin")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 16, height: 16)
                            .foregroundStyle(.white)
                            .font(.headline)
                        
                        Text("\(Constants.promptCreditAmount)")
                    }
                }
                .modifier(GenerateButtonTextModifier())
            }
        }
    }

    var upscaleSection: some View {
        Button(action: {
            showUpscaleCategoriesView = true
        }) {
            let url = URL(fileURLWithPath: Bundle.main.path(forResource: "stable-image-upscale", ofType: "mp4")!)

            VStack {
                VideoPlayerView(url: url)

                Text("Upscale")
                    .font(.headline)
                    .fontWeight(.semibold)
            }
        }
        .tint(.primary)
    }

    var editSection: some View {
        Button(action: {
            showEditCategoriesView = true
        }) {
            let url = URL(fileURLWithPath: Bundle.main.path(forResource: "stable-image-edit", ofType: "mp4")!)

            VStack {
                VideoPlayerView(url: url)

                Text("Edit")
                    .font(.headline)
                    .fontWeight(.semibold)
            }
        }
        .tint(.primary)
    }
    
    var imageToVideoSection: some View {
        Button(action: {
            showImageToVideoView = true
        }) {
            let url = URL(fileURLWithPath: Bundle.main.path(forResource: "image-to-video", ofType: "mp4")!)

            VStack {
                VideoPlayerView(url: url)

                Text("Image to Video")
                    .font(.headline)
                    .fontWeight(.semibold)
            }
        }
        .tint(.primary)
        .overlay(alignment: .topTrailing) {
            Text("New")
                .modifier(NewBannerModifier())
        }
    }

    var coolGenerators: some View {
        VStack(spacing: 8) {
            Text("Specials - Try these out!")
                .foregroundStyle(.secondary)
                .modifier(HeaderModifier())

            VStack(spacing: 12) {
                imageToVideoSection
                editSection
                upscaleSection
            }
        }
    }
    
    var specialGenerators: some View {
        SpecialSliderView()
    }
    
    
    var toolbarContent: some ToolbarContent {
        return Group {
            ToolbarItem(placement: .topBarLeading) {
                Button(action: {
                    showCreditView = true
                }, label: {
                    HStack {
                        Image("coin")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 16, height: 16)
                        
                        Text("\(cloudKitVM.userProfile?.credits ?? 0)")
                    }
                    .modifier(BadgeModifier())
                })
                .opacity(paywallViewModel.isSubcriptionActive ? 0 : 1)
            }
            
            ToolbarItem(placement: .topBarTrailing) {
                Button(action: {
                    if paywallViewModel.isSubcriptionActive {
                        showProView = true
                    } else {
                        showStoreView = true
                    }
                }, label: {
                    Image(systemName: "storefront.fill")
                        .font(.headline)
                        .foregroundStyle(Color.accentColor)
                        .modifier(Shimmer())
                })
            }
        }
    }
}

// MARK: FUNCTIONS

extension GenerateView {
    func handleSuprizeMeButtonTapped() {
        let randomPrompt = PromptModel.getRandomPrompt()
        generateVM.prompt = randomPrompt.prompt
        generateVM.selectedStyle = randomPrompt.style
        generateVM.selectedShape = randomPrompt.shape
    }

    func handleGeneratePrompt() {
        let hasEnoughCredits = cloudKitVM.hasEnoughCredits(amount: Constants.promptCreditAmount)

        if hasEnoughCredits {
            generateVM.generateWithPrompt()
        } else {
            showCreditView = true
        }
    }
}

#Preview {
    NavigationStack {
        GenerateView()
            .environmentObject(GenerateViewModel())
            .environmentObject(PaywallViewModel())
            .environmentObject(CloudKitViewModel())
    }
}
