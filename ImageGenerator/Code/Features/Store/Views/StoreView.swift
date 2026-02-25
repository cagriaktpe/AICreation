//
//  StoreView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 6.04.2025.
//

import SwiftUI

struct StoreView: View {
    @EnvironmentObject private var cloudKitVM: CloudKitViewModel

    @StateObject private var vm = StoreViewModel()

    @State private var showSuccessModal: Bool = false

    @Binding var isPresented: Bool

    var body: some View {
        ZStack {
            content
            .padding(.top, 16)
            .background {
                Image("paywall_background")
                    .resizable()
                    .scaledToFill()
                    .overlay {
                        Color.black.opacity(0.5)
                    }
                    .ignoresSafeArea()
            }

            if showSuccessModal {
                PurchaseSuccessView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background {
                        Color.black.opacity(0.5)
                            .ignoresSafeArea()
                    }
                    .onAppear {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                            withAnimation {
                                showSuccessModal = false
                                isPresented = false
                            }
                        }
                    }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Text("Credit: \(cloudKitVM.userProfile?.credits ?? 0)")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(Color.white)
            }

            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    isPresented.toggle()
                } label: {
                    Image(systemName: "xmark")
                        .foregroundColor(.white)
                        .fontWeight(.semibold)
                }
            }
        }
    }
}

extension StoreView {
    var content: some View {
        VStack(spacing: 16) {
            Text("Get More Credits to Create More!")
                .font(.title)
                .fontWeight(.bold)
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(Color.white.gradient)
            
            Text("Choose the perfect package to enhance your experience, access advanced features, and create stunning images effortlessly.")
                .font(.subheadline)
                .bold()
                .foregroundStyle(Color.white.gradient)
                .multilineTextAlignment(.leading)
                .frame(maxWidth: .infinity, alignment: .leading)

            VStack(spacing: 16) {
                ForEach(vm.packages) { package in
                    Button(action: {
                        vm.selectedPackage = package
                    }) {
                        ProductRow(package: package, isPopular: package.identifier == vm.popularId, isSelected: vm.selectedPackage == package)
                    }
                }
            }
            .padding(.bottom, 2)

            Button(action: {
                vm.purchase { returnedCreditAmount in
                    cloudKitVM.addCredit(amount: returnedCreditAmount)

                    if returnedCreditAmount > 0 {
                        withAnimation {
                            showSuccessModal = true
                        }
                    }
                }
            }) {
                if vm.isLoading {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: Color.white))
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color("SpecialColor").gradient)
                        .cornerRadius(8)
                } else {
                    Text("Continue")
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundStyle(Color.white.gradient)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color("SpecialColor").gradient)
                        .cornerRadius(8)
                }
            }
            .disabled(vm.isLoading)

            bottomRowSection
        }
        .padding(.horizontal)
        .background(.clear)
        .frame(maxHeight: .infinity, alignment: .bottom)
    }

    var bottomRowSection: some View {
        HStack {
            Link("Terms of Use", destination: URL(string: "https://www.apple.com/legal/internet-services/itunes/dev/stdeula/")!)

            Link("Privacy Policy", destination: URL(string: "https://sites.google.com/view/aicreation-privacy-policy/home?pli=1")!)
        }
        .font(.caption)
        .foregroundStyle(Color.white.gradient)
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    NavigationStack {
        StoreView(isPresented: .constant(true))
    }
    .environmentObject(CloudKitViewModel())
}

import RevenueCat
import SwiftUI

struct ProductRow: View {
    var package: Package
    var isPopular: Bool = false
    var isSelected: Bool = false

    let isSmallDevice = UIScreen.main.bounds.width <= 375

    var currencyCode: String {
        return package.storeProduct.currencyCode ?? ""
    }

    var description: String {
        switch package.storeProduct.productIdentifier {
        case "com.sametcagriaktepe.ImageGenerator.starterPack":
            return "Perfect for new users."
        case "com.sametcagriaktepe.ImageGenerator.standardPack":
            return "Designed for intermediate users."
        case "com.sametcagriaktepe.ImageGenerator.premiumPack":
            return "Great for advanced users."
        case "com.sametcagriaktepe.ImageGenerator.superPack":
            return "Perfect for long-term use and big projects."
        default:
            return "Ideal for a small trial or basic use! Perfect for new users."
        }
    }

    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        HStack {
            VStack(spacing: 8) {
                HStack {
                    Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                        .foregroundStyle(isSelected ? Color("SpecialColor").gradient : Color.gray.gradient)
                        .font(isSmallDevice ? .body : .title2)

                    let localizedTitle = package.storeProduct.localizedTitle

                    Text("\(localizedTitle) (\(package.storeProduct.localizedDescription))")
                        .font(.headline)
                        .tint(.primary)
                        .fontWeight(.semibold)
                        .multilineTextAlignment(.leading)

                    Spacer()
                }

                Text(description)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .font(.subheadline)
                    .fontWeight(.regular)
                    .foregroundStyle(.gray)
                    .multilineTextAlignment(.leading)

                HStack {
                    Spacer()
                }
            }

            let price = package.storeProduct.price

            Text(price, format: .currency(code: currencyCode))
                .font(.headline)
                .fontWeight(.semibold)
                .tint(.primary)
                .foregroundStyle(.primary)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(colorScheme == .dark ? Color(UIColor.secondarySystemGroupedBackground) : Color(UIColor.systemGroupedBackground))
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .strokeBorder(Color("SpecialColor").gradient, lineWidth: isSelected ? 2 : 0)
        )
        .overlay(alignment: .topTrailing) {
            if isPopular {
                Text("POPULAR")
                    .padding(6)
                    .foregroundColor(.white)
                    .background(Color("SpecialColor"))
                    .font(.caption)
                    .bold()
                    .clipShape(RoundedRectangle(cornerRadius: 6))
                    .offset(x: -10, y: -10)
            }
        }
    }
}
