//
//  CreativeUpscaleView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 31.03.2025.
//

import PhotosUI
import SwiftUI

struct CreativeUpscaleView: View {
    @EnvironmentObject private var cloudKitVM: CloudKitViewModel

    @StateObject private var creativeUpscaleVM = CreativeUpscaleViewModel()

    @State private var showCreditView = false
    @State private var timePassedInSecond = 0
    @State private var shouldStopTimer = false

    let creditAmount = Constants.creativeUpscaleCreditAmount

    private var isIpad: Bool {
        UIDevice.current.userInterfaceIdiom == .pad
    }

    @State private var timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        ZStack {
            content

            if creativeUpscaleVM.isLoading {
                LoadingView()
            }
        }
        .navigationTitle("Creative Upscaler")
        .navigationBarTitleDisplayMode(.inline)
        .disabled(creativeUpscaleVM.isLoading)
        .fullScreenCover(isPresented: $showCreditView) {
            NavigationStack {
                CreditView(isPresented: $showCreditView)
            }
        }
        .sheet(isPresented: $creativeUpscaleVM.showResultSheet) {
            NavigationStack {
                CreativeUpscaleResultView(creativeUpscaleVM: creativeUpscaleVM)
            }
        }
        .onReceive(creativeUpscaleVM.$isSuccessful) { value in
            if value {
                cloudKitVM.useCredit(amount: creditAmount)
            }
        }
        .onReceive(creativeUpscaleVM.$isImageFetched) { value in
            if value {
                shouldStopTimer = true
                guard let image = creativeUpscaleVM.resultImage else { return }
                cloudKitVM.addImage(image: image, prompt: creativeUpscaleVM.prompt, generatorType: GeneratorType.creativeUpscale.rawValue, database: .publicDatabase)
            }
        }
        .alert(isPresented: $creativeUpscaleVM.showErrorAlert, error: creativeUpscaleVM.error) {
            Button("OK", role: .cancel) {
                shouldStopTimer = false
            }
        }
        .onReceive(timer) { _ in
            if shouldStopTimer {
                timer.upstream.connect().cancel()
                return
            }

            timePassedInSecond += 1
            if timePassedInSecond % 10 == 0 {
                creativeUpscaleVM.fetchResult()
                timePassedInSecond = 0
            }
        }
    }
}

// MARK: - SUB VIEWS

extension CreativeUpscaleView {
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

            PhotosPicker(selection: $creativeUpscaleVM.imageSelection, matching: .images) {
                if let image = creativeUpscaleVM.selectedImage {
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
            promptSection
            buttonSection
        }
    }

    var promptSection: some View {
        VStack(spacing: 8) {
            Text("Prompt")
                .modifier(HeaderModifier())

            TextField("Describe what you wish to see in the output image. (ex: cute fluffy white kitten floating in space, pastel colors)", text: $creativeUpscaleVM.prompt, axis: .vertical)
                .lineLimit(4 ... 5)
                .padding()
                .background(Color(UIColor.secondarySystemBackground))
                .cornerRadius(10)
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

extension CreativeUpscaleView {
    func handleUpscale() {
        let hasEnoughCredits = cloudKitVM.hasEnoughCredits(amount: creditAmount)

        if hasEnoughCredits {
            creativeUpscaleVM.upscaleImage()

            shouldStopTimer = false
            timer.upstream.connect().cancel()
            timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
        } else {
            showCreditView = true
        }
    }
}

#Preview {
    NavigationStack {
        CreativeUpscaleView()
    }
}
