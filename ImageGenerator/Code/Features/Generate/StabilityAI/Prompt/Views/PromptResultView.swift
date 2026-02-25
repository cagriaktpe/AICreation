//
//  PromptResultView.swift
//  ImageGenerator
//
//  Created by Samet Çağrı Aktepe on 24.09.2024.
//

import SwiftUI
import SwiftUIImageViewer
import StoreKit

struct PromptResultView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.requestReview) var requestReview
    
    @EnvironmentObject private var cloudKitVM: CloudKitViewModel
    
    @StateObject var vm: PromptResultViewModel

    @State private var showFullScreen = false
    @State private var showEditPrompt = false
    @State private var showCreditView = false

    let isIpad = UIDevice.current.userInterfaceIdiom == .pad
    
    init(generateVM: GenerateViewModel) {
        _vm = StateObject(wrappedValue: PromptResultViewModel(image: generateVM.image, generatedImageModel: generateVM.generatedImageModel, prompt: generateVM.prompt, selectedStyle: generateVM.selectedStyle, selectedShape: generateVM.selectedShape))
    }

    var body: some View {
        ZStack {
            ScrollView {
                VStack(spacing: 28) {
                    imageSection

                    buttonsSection
                        .frame(maxWidth: .infinity)

                    saveButton
                }
                .padding(.horizontal)
            }

            if vm.isLoading {
                LoadingView()
            }
        }
        .scrollIndicators(.hidden)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar { toolbarContent }
        .fullScreenCover(isPresented: $showFullScreen) {
            SwiftUIImageViewer(image: Image(uiImage: vm.image ?? UIImage()))
                .overlay(alignment: .topTrailing) {
                    closeButton
                }
        }
        .fullScreenCover(isPresented: $showCreditView) {
            NavigationStack {
                CreditView(isPresented: $showCreditView)
            }
        }
        .alert(isPresented: $vm.showErrorAlert, error: vm.error, actions: {
            Button("OK", role: .cancel) { }
        })
        .sheet(isPresented: $showEditPrompt) {
            EditPromptView(vm: vm, prompt: $vm.prompt, style: $vm.selectedStyle, shape: $vm.selectedShape, isPresented: $showEditPrompt)
                .padding()
                .presentationDetents([.fraction(0.35), .fraction(0.40)])
        }
        .onReceive(vm.$isSuccessful) { value in
            if value {
                cloudKitVM.useCredit(amount: Constants.promptCreditAmount)
                guard let image = vm.image else { return }
                cloudKitVM.addImage(image: image, prompt: vm.prompt, style: vm.selectedStyle.rawValue, generatorType: GeneratorType.prompt.rawValue, database: .publicDatabase)
            }
        }
        .onAppear {
            requestReview()
        }
    }
}

// MARK: SUBVIEWS

extension PromptResultView {
    var imageSection: some View {
        Image(uiImage: vm.generatedImageModel?.image ?? UIImage())
            .resizable()
            .scaledToFit()
            .frame(height: isIpad ? UIScreen.main.bounds.height / 3.2 : UIScreen.main.bounds.height / 2)
            .contentShape(Rectangle())
            .clipShape(RoundedRectangle(cornerRadius: 10))
    }

    var buttonsSection: some View {
        HStack {
            SquareButtonView(imageName: "arrow.up.left.and.arrow.down.right", caption: "Enlarge Image") {
                showFullScreen.toggle()
            }
            .frame(maxWidth: .infinity)

            SquareButtonView(imageName: "arrow.triangle.2.circlepath", caption: "Generate Again") {
                handleGeneratePrompt()
            }
            .frame(maxWidth: .infinity)

            SquareButtonView(imageName: "square.and.pencil", caption: "Edit Prompt") {
                showEditPrompt.toggle()
            }
            .frame(maxWidth: .infinity)
        }
    }

    @ViewBuilder
    var saveButton: some View {
        if let image = vm.generatedImageModel?.image {
            ShareLink(item: Image(uiImage: image), preview: SharePreview("Share your image", image: Image(uiImage: image)), label: {
                HStack {
                    Text("Share Your Image")

                    Image(systemName: "square.and.arrow.up.fill")
                }
                .padding()
                .frame(maxWidth: .infinity)
                .foregroundStyle(.white.gradient)
                .background(Color.accentColor.gradient)
                .cornerRadius(8)
            })
            .disabled(vm.isLoading)
        }
    }
    
    var toolbarContent: some ToolbarContent {
        ToolbarItem(placement: .topBarLeading) {
            Button {
                dismiss()
            } label: {
                Image(systemName: "xmark")
            }
            .disabled(vm.isLoading)
        }
    }
    
    private var closeButton: some View {
        Button {
            showFullScreen = false
        } label: {
            Image(systemName: "xmark")
                .font(.headline)
        }
        .buttonStyle(.bordered)
        .clipShape(Circle())
        .padding(.vertical)
    }
}

// MARK: FUNCTIONS

extension PromptResultView {
    func handleGeneratePrompt() {
        let hasEnoughCredits = cloudKitVM.hasEnoughCredits(amount: Constants.promptCreditAmount)
        
        if hasEnoughCredits {
            vm.generateWithPrompt()
        } else {
            showCreditView = true
        }
    }
}

#Preview {
    NavigationStack {
        PromptResultView(generateVM: GenerateViewModel())
    }
}
