//
//  SearchAndRecolorView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 1.04.2025.
//

import PhotosUI
import SwiftUI

struct SearchAndRecolorView: View {
    @EnvironmentObject private var cloudKitVM: CloudKitViewModel

    @StateObject private var searchAndRecolorVM = SearchAndRecolorViewModel()

    @State private var showCreditView = false
    
    let creditAmount = Constants.searchAndRecolorCreditAmount

    private var isIpad: Bool {
        UIDevice.current.userInterfaceIdiom == .pad
    }

    var body: some View {
        ZStack {
            content

            if searchAndRecolorVM.isLoading {
                LoadingView()
            }
        }
        .navigationTitle("Search and Recolor")
        .navigationBarTitleDisplayMode(.inline)
        .disabled(searchAndRecolorVM.isLoading)
        .fullScreenCover(isPresented: $showCreditView) {
            NavigationStack {
                CreditView(isPresented: $showCreditView)
            }
        }
        .sheet(isPresented: $searchAndRecolorVM.showResultSheet) {
            NavigationStack {
                SearchAndRecolorResultView(searchAndRecolorVM: searchAndRecolorVM)
            }
        }
        .onReceive(searchAndRecolorVM.$isSuccessful) { value in
            if value {
                cloudKitVM.useCredit(amount: creditAmount)
                guard let image = searchAndRecolorVM.resultImage else { return }
                cloudKitVM.addImage(image: image, prompt: searchAndRecolorVM.prompt, selectPrompt: searchAndRecolorVM.selectPrompt, generatorType: GeneratorType.searchAndRecolor.rawValue, database: .publicDatabase)
            }
        }
        .alert(isPresented: $searchAndRecolorVM.showErrorAlert, error: searchAndRecolorVM.error) {
            Button("OK", role: .cancel) {}
        }
    }
}

// MARK: - SUB VIEWS

extension SearchAndRecolorView {
    var content: some View {
        ScrollView {
            VStack(spacing: 16) {
                imageSection
                buttons
            }
            .padding()
        }
    }

    var imageSection: some View {
        VStack(spacing: 8) {
            Text("Select an Image")
                .modifier(HeaderModifier())
            
            PhotosPicker(selection: $searchAndRecolorVM.imageSelection, matching: .images) {
                if let image = searchAndRecolorVM.selectedImage {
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

    var buttons: some View {
        VStack(spacing: 16) {
            selectPromptSection
            promptSection
            buttonSection
        }
    }

    var promptSection: some View {
        VStack(spacing: 8) {
            Text("New Color")
                .modifier(HeaderModifier())
            
            TextField("Enter the desired color (ex: deep blue, bright red)", text: $searchAndRecolorVM.prompt, axis: .vertical)
                .lineLimit(3 ... 5)
                .padding()
                .background(Color(UIColor.secondarySystemBackground))
                .cornerRadius(10)
        }
    }

    var selectPromptSection: some View {
        VStack(spacing: 8) {
            Text("Object to Recolor")
                .modifier(HeaderModifier())
            
            TextField("Specify the object in the image to recolor (ex: car, dress)", text: $searchAndRecolorVM.selectPrompt, axis: .vertical)
                .lineLimit(3 ... 5)
                .padding()
                .background(Color(UIColor.secondarySystemBackground))
                .cornerRadius(10)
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

extension SearchAndRecolorView {
    func handleGenerate() {
        let hasEnoughCredits = cloudKitVM.hasEnoughCredits(amount: creditAmount)

        if hasEnoughCredits {
            searchAndRecolorVM.searchAndRecolor()
        } else {
            showCreditView = true
        }
    }
}

#Preview {
    NavigationStack {
        SearchAndRecolorView()
    }
}
