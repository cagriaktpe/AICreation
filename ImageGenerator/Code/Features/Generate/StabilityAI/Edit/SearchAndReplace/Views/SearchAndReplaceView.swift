//
//  SearchAndReplaceView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 3.04.2025.
//

import SwiftUI
import PhotosUI

struct SearchAndReplaceView: View {
    
    @EnvironmentObject private var cloudKitVM: CloudKitViewModel
    
    @StateObject private var searchAndReplaceVM = SearchAndReplaceViewModel()
    
    @State private var showCreditView = false
    
    let creditAmount = Constants.searchAndReplaceCreditAmount
    
    private var isIpad: Bool {
        UIDevice.current.userInterfaceIdiom == .pad
    }
    
    var body: some View {
        ZStack {
            content

            if searchAndReplaceVM.isLoading {
                LoadingView()
            }
        }
        .navigationTitle("Search and Replace")
        .navigationBarTitleDisplayMode(.inline)
        .disabled(searchAndReplaceVM.isLoading)
        .fullScreenCover(isPresented: $showCreditView) {
            NavigationStack {
                CreditView(isPresented: $showCreditView)
            }
        }
        .sheet(isPresented: $searchAndReplaceVM.showResultSheet) {
            NavigationStack {
                SearchAndReplaceResultView(searchAndReplaceVM: searchAndReplaceVM)
            }
        }
        .onReceive(searchAndReplaceVM.$isSuccessful) { value in
            if value {
                cloudKitVM.useCredit(amount: creditAmount)
                guard let image = searchAndReplaceVM.resultImage else { return }
                cloudKitVM.addImage(image: image, prompt: searchAndReplaceVM.prompt, searchPrompt: searchAndReplaceVM.searchPrompt, generatorType: GeneratorType.searchAndReplace.rawValue, database: .publicDatabase)
            }
        }
        .alert(isPresented: $searchAndReplaceVM.showErrorAlert, error: searchAndReplaceVM.error) {
            Button("OK", role: .cancel) {}
        }
    }
}

// MARK: - SUB VIEWS
extension SearchAndReplaceView {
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
            
            PhotosPicker(selection: $searchAndReplaceVM.imageSelection, matching: .images) {
                if let image = searchAndReplaceVM.selectedImage {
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
            searchPromptSection
            promptSection
            buttonSection
        }
    }
    
    var promptSection: some View {
        VStack(spacing: 8) {
            Text("New Object")
                .modifier(HeaderModifier())
            
            TextField("Enter the new item to replace with (ex: cat, tree, spaceship)", text: $searchAndReplaceVM.prompt, axis: .vertical)
                .lineLimit(3 ... 5)
                .padding()
                .background(Color(UIColor.secondarySystemBackground))
                .cornerRadius(10)
        }
    }
    
    var searchPromptSection: some View {
        VStack(spacing: 8) {
            Text("Object to Replace")
                .modifier(HeaderModifier())
            
            TextField("Specify the object in the image to replace (ex: car, dog, building)", text: $searchAndReplaceVM.searchPrompt, axis: .vertical)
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

// MARK: - FUNCTIONS
extension SearchAndReplaceView {
    func handleGenerate() {
        let hasEnoughCredits = cloudKitVM.hasEnoughCredits(amount: creditAmount)
        
        if hasEnoughCredits {
            searchAndReplaceVM.searchAndReplace()
        } else {
            showCreditView = true
        }
    }
}

#Preview {
    NavigationStack {
        SearchAndReplaceView()
    }
}
