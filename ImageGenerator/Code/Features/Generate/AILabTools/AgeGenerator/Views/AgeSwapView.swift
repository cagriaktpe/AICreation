//
//  AgeSwapView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 27.04.2025.
//

import PhotosUI
import SwiftUI

struct AgeSwapView: View {
    @EnvironmentObject private var cloudKitVM: CloudKitViewModel

    @StateObject private var vm = AgeSwapViewModel()

    @State private var showCreditView = false

    let creditAmount = Constants.ageSwapCreditAmount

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
        .navigationTitle("Age Swap")
        .navigationBarTitleDisplayMode(.inline)
        .disabled(vm.isLoading)
        .sheet(isPresented: $vm.showResultSheet) {
            NavigationStack {
                AgeSwapResultView(ageSwapVM: vm)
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
                cloudKitVM.addImage(image: image, generatorType: GeneratorType.ageSwap.rawValue, database: .publicDatabase)
            }
        }
        .alert(isPresented: $vm.showErrorAlert, error: vm.error) {
            Button("OK", role: .cancel) {}
        }
    }
}

// MARK: - SUB VIEWS

extension AgeSwapView {
    var content: some View {
        ScrollView {
            VStack(spacing: 16) {
                imageSection
                    .padding(.horizontal)

                ageSlider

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

            Text("Ensure the face is clearly visible in your image. The more visible the face, the better the results.")
                .modifier(SubheadlineModifier())
        }
    }

    var ageSlider: some View {
        VStack(spacing: 8) {
            Text("Select a Target Age")
                .modifier(HeaderModifier())

            Slider(value: $vm.selectedAge, in: vm.ageOptions, step: 1) {
                Text("Age")
            } minimumValueLabel: {
                Text(String(Int(vm.ageOptions.lowerBound)))
            } maximumValueLabel: {
                Text(String(Int(vm.ageOptions.upperBound)))
            }

            Text("\(Int(vm.selectedAge)) years old")
                .modifier(SubheadlineModifier())
        }
        .padding(.horizontal)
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

// MARK: - FUNCTIONS

extension AgeSwapView {
    func handleUpscale() {
        let hasEnoughCredits = cloudKitVM.hasEnoughCredits(amount: creditAmount)

        if hasEnoughCredits {
            vm.useAgeGenerator()
        } else {
            showCreditView = true
        }
    }
}

#Preview {
    NavigationStack {
        AgeSwapView()
    }
}
