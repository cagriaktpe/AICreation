//
//  CartoonGeneratorView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 20.04.2025.
//

import PhotosUI
import SwiftUI

struct CartoonGeneratorView: View {
    @EnvironmentObject private var cloudKitVM: CloudKitViewModel

    @StateObject private var vm = CartoonGeneratorViewModel()

    @State private var showCreditView = false
    @State private var timePassedInSecond = 0
    @State private var shouldStopTimer = false

    let creditAmount = Constants.cartoonCreditAmount

    private var isIpad: Bool {
        UIDevice.current.userInterfaceIdiom == .pad
    }

    @State private var timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        ZStack {
            content

            if vm.isLoading {
                LoadingView()
            }
        }
        .navigationTitle("Cartoon Generator")
        .navigationBarTitleDisplayMode(.inline)
        .disabled(vm.isLoading)
        .fullScreenCover(isPresented: $showCreditView) {
            NavigationStack {
                CreditView(isPresented: $showCreditView)
            }
        }
        .sheet(isPresented: $vm.showResultSheet, onDismiss: {
            vm.resetData()
        }) {
            NavigationStack {
                CartoonGeneratorResultView(cartoonGeneratorVM: vm)
            }
        }
        .onReceive(vm.$isSuccessful) { value in
            if value {
                cloudKitVM.useCredit(amount: creditAmount)
            }
        }
        .onReceive(vm.$isImageFetched) { value in
            if value {
                shouldStopTimer = true
                guard let image = vm.resultImage else { return }
                cloudKitVM.addImage(image: image, generatorType: GeneratorType.cartoon.rawValue, database: .publicDatabase)
            }
        }
        .alert(isPresented: $vm.showErrorAlert, error: vm.error) {
            Button("OK", role: .cancel) {
                shouldStopTimer = true
            }
        }
        .onReceive(timer) { _ in
            if shouldStopTimer {
                timer.upstream.connect().cancel()
                return
            }

            timePassedInSecond += 1
            if timePassedInSecond % 10 == 0 {
                vm.fetchResult()
                timePassedInSecond = 0
            }
        }
    }
}

// MARK: - SUB VIEWS

extension CartoonGeneratorView {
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
        }
    }

    var sliderSection: some View {
        VStack(spacing: 8) {
            Text("Select a Cartoon Style")
                .modifier(HeaderModifier())
                .padding(.leading)

            CartoonStyleSliderView(selectedStyle: $vm.selectedStyle)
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

extension CartoonGeneratorView {
    func handleUpscale() {
        let hasEnoughCredits = cloudKitVM.hasEnoughCredits(amount: creditAmount)

        if hasEnoughCredits {
            vm.useCartoonGenerator()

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
        CartoonGeneratorView()
    }
}
