//
//  FastUpscaleView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 16.03.2025.
//

import SwiftUI
import SwiftUIImageViewer

struct FastUpscaleResultView: View {
    
    @Environment(\.dismiss) private var dismiss
    
    @EnvironmentObject private var cloudKitVM: CloudKitViewModel
    
    @StateObject private var vm: FastUpscaleResultViewModel
    
    @State private var showFullScreen = false
    @State private var showCreditView = false
        
    let isIpad = UIDevice.current.userInterfaceIdiom == .pad
    
    init(fastUpscaleVM: FastUpscaleViewModel) {
        self._vm = StateObject(wrappedValue: FastUpscaleResultViewModel(image: fastUpscaleVM.resultImage))
    }
    
    var body: some View {
        ZStack {
            content
            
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
        .onReceive(vm.$isSuccessful) { value in
            if value {
                cloudKitVM.useCredit(amount: Constants.fastUpscaleCreditAmount)
                guard let image = vm.image else { return }
                cloudKitVM.addImage(image: image, generatorType: GeneratorType.fastUpscale.rawValue, database: .publicDatabase)
            }
        }
    }
}

// MARK: - SUB VIEWS
extension FastUpscaleResultView {
    var content: some View {
        ScrollView {
            VStack(spacing: 28) {
                imageSection

                buttonsSection
                    .frame(maxWidth: .infinity)
                
                saveButton
            }
            .padding(.horizontal)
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
    
    var imageSection: some View {
        Image(uiImage: vm.image ?? UIImage(named: "pikachu")!)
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
                handleGenerateAgain()
            }
            .frame(maxWidth: .infinity)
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
    
    @ViewBuilder
    var saveButton: some View {
        if let image = vm.image {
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
}

// MARK: - FUNCTIONS
extension FastUpscaleResultView {
    func handleGenerateAgain() {
        let hasEnoughCredits = cloudKitVM.hasEnoughCredits(amount: Constants.fastUpscaleCreditAmount)
        
        if hasEnoughCredits {
            vm.generateAgain()
        } else {
            showCreditView = true
        }
    }
}

#Preview {
    NavigationStack {
        FastUpscaleResultView(fastUpscaleVM: FastUpscaleViewModel())
    }
}
