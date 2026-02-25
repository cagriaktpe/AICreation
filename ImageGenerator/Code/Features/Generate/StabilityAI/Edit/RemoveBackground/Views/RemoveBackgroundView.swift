//
//  RemoveBackgroundView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 3.04.2025.
//

import PhotosUI
import SwiftUI

struct RemoveBackgroundView: View {
    @EnvironmentObject private var cloudKitVM: CloudKitViewModel

    @StateObject private var removeBackgroundVM = RemoveBackgroundViewModel()

    @State private var showCreditView = false

    let creditAmount = Constants.removeBackgroundCreditAmount

    private var isIpad: Bool {
        UIDevice.current.userInterfaceIdiom == .pad
    }

    var body: some View {
        ZStack {
            content

            if removeBackgroundVM.isLoading {
                LoadingView()
            }
        }
        .navigationTitle("Remove Background")
        .navigationBarTitleDisplayMode(.inline)
        .disabled(removeBackgroundVM.isLoading)
        .fullScreenCover(isPresented: $showCreditView) {
            NavigationStack {
                CreditView(isPresented: $showCreditView)
            }
        }
        .sheet(isPresented: $removeBackgroundVM.showResultSheet) {
            NavigationStack {
                RemoveBackgroundResultView(removeBackgroundVM: removeBackgroundVM)
            }
        }
        .onReceive(removeBackgroundVM.$isSuccessful) { value in
            if value {
                cloudKitVM.useCredit(amount: creditAmount)
                guard let image = removeBackgroundVM.resultImage else { return }
                cloudKitVM.addImage(image: image, generatorType: GeneratorType.removeBackground.rawValue, database: .publicDatabase)
            }
        }
        .alert(isPresented: $removeBackgroundVM.showErrorAlert, error: removeBackgroundVM.error) {
            Button("OK", role: .cancel) {}
        }
    }
}

// MARK: - SUB VIEWS

extension RemoveBackgroundView {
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

            PhotosPicker(selection: $removeBackgroundVM.imageSelection, matching: .images) {
                if let image = removeBackgroundVM.selectedImage {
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

extension RemoveBackgroundView {
    func handleGenerate() {
        let hasEnoughCredits = cloudKitVM.hasEnoughCredits(amount: creditAmount)

        if hasEnoughCredits {
            removeBackgroundVM.removeBackground()
        } else {
            showCreditView = true
        }
    }
}

#Preview {
    NavigationStack {
        RemoveBackgroundView()
    }
}
