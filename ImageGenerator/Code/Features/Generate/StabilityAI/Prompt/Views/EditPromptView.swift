//
//  EditPromptView.swift
//  ImageGenerator
//
//  Created by Samet Çağrı Aktepe on 25.09.2024.
//

import SwiftUI

struct EditPromptView: View {
    @EnvironmentObject var paywallViewModel: PaywallViewModel
    @EnvironmentObject var cloudKitVM: CloudKitViewModel
    
    @ObservedObject var vm: PromptResultViewModel

    @Binding var prompt: String
    @Binding var style: PhotoStyles
    @Binding var shape: PhotoShape
    @Binding var isPresented: Bool

    @State private var showAlert = false
    @State private var alertMessage = ""
    @State private var showPaywallView = false
    @State private var showCreditView = false

    var body: some View {
        ZStack {
            VStack {
                HStack {
                    Text("Prompt")
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundStyle(.secondary)

                    Spacer()
                }

                TextField("Type a prompt", text: $prompt, axis: .vertical)
                    .lineLimit(3 ... 5)
                    .padding()
                    .background(Color(UIColor.secondarySystemBackground))
                    .cornerRadius(8)

                Button(action: generateButtonTapped) {
                    Text("Generate Image")
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundStyle(Color.white.gradient)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.accentColor.gradient)
                        .cornerRadius(8)
                }
            }
        }
        .fullScreenCover(isPresented: $showCreditView) {
            NavigationStack {
                CreditView(isPresented: $showCreditView)
            }
        }
        .onTapGesture {
            hideKeyboard()
        }
    }
}

// MARK: FUNCTIONS

extension EditPromptView {
    func showAlert(message: String) {
        alertMessage = message
        showAlert = true
    }

    func generateButtonTapped() {
        let hasEnoughCredits = cloudKitVM.hasEnoughCredits(amount: Constants.promptCreditAmount)
        
        if hasEnoughCredits {
            vm.generateWithPrompt()
            isPresented = false
        } else {
            showCreditView = true
        }
    }
}
