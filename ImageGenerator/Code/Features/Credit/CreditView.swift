//
//  CreditView.swift
//  ImageGenerator
//
//  Created by Samet Çağrı Aktepe on 16.11.2024.
//

import SwiftUI

struct CreditView: View {
    @Environment(\.dismiss) var dismiss

    @EnvironmentObject var cloudKitVM: CloudKitViewModel

    @State private var showStoreView = false
    @State private var showSuccessModal = false
    @State private var showComebackLaterModal = false

    @Binding var isPresented: Bool

    var body: some View {
        ZStack {
            content

            topPart

            if showSuccessModal {
                CreditEarnedView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background {
                        Color.black.opacity(0.5)
                            .ignoresSafeArea()
                    }
                    .onAppear {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                            withAnimation {
                                showSuccessModal = false
                            }
                        }
                    }
            }
            
            if showComebackLaterModal {
                ComebackLaterView()
                    .padding()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background {
                        Color.black.opacity(0.5)
                            .ignoresSafeArea()
                    }
                    .onAppear {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                            withAnimation {
                                showComebackLaterModal = false
                            }
                        }
                    }
            }
        }
        .toolbar { toolbarContent }
        .fullScreenCover(isPresented: $showStoreView) {
            NavigationStack {
                StoreView(isPresented: $showStoreView)
            }
        }
        .toolbarBackground(.hidden, for: .navigationBar)
    }
}

// MARK: - SUB VIEWS

extension CreditView {
    var content: some View {
        ScrollView {
            VStack(spacing: 16) {
                Image("dog")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 240)
                    .cornerRadius(16)

                HStack(spacing: 12) {
                    Image(systemName: "star.circle.fill")
                        .font(.largeTitle)
                        .foregroundColor(Color.accentColor)

                    Text("Credit: \(cloudKitVM.userProfile?.credits ?? 0)")
                        .fontWeight(.semibold)
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(.secondarySystemBackground))
                }

                Text("Credit is used to generate images. You can get more credit by purchasing a package")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(.secondarySystemBackground))
                    }
                
//                Button(action: {
//                    RewardedAdManager.shared.show { rewardAmount, failed in
//                        if failed {
//                            showComebackLaterModal = true
//                            return
//                        }
//                        
//                        if rewardAmount > 0 {
//                            cloudKitVM.addCredit(amount: rewardAmount)
//                            showSuccessModal = true
//                        }
//                    }
//                }) {
//                    VStack(spacing: 8) {
//                        Image(systemName: "play.tv")
//                            .foregroundColor(.white)
//                            .font(.title2)
//
//                        Text("Watch Ads to Earn Free Credits")
//                            .font(.headline)
//                            .fontWeight(.semibold)
//                            .foregroundStyle(Color.white)
//                    }
//                    .padding()
//                    .frame(maxWidth: .infinity)
//                    .background(Color.purple.gradient)
//                    .cornerRadius(8)
//                    .overlay(alignment: .topTrailing) {
//                        Text("\(RewardedAdManager.shared.dailyAdLimit - RewardedAdManager.shared.adsWatchedToday)/\(RewardedAdManager.shared.dailyAdLimit)")
//                            .font(.title2)
//                            .fontWeight(.semibold)
//                            .foregroundStyle(.white)
//                            .padding(8)
//                    }
//                }

                Button(action: {
                    showStoreView = true
                }) {
                    Text("Purchase Credit")
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundStyle(Color.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.orange.gradient)
                        .cornerRadius(8)
                }
            }
            .padding(.top, 64)
            .padding(.horizontal)
        }
    }

    var topPart: some View {
        VStack {
            Spacer()
                .frame(height: UIScreen.main.bounds.height / 30)
            Text("Credit")
        }
        .foregroundStyle(.white)
        .font(.title)
        .fontWeight(.semibold)
        .padding()
        .frame(maxWidth: .infinity)
        .background(
            LinearGradient(gradient: Gradient(colors: [Color(hue: 0.75, saturation: 0.7, brightness: 0.6), Color(hue: 0.6, saturation: 0.7, brightness: 0.6)]), startPoint: .topLeading, endPoint: .bottomTrailing)
        )
        .frame(maxHeight: .infinity, alignment: .top)
        .ignoresSafeArea()
    }

    var toolbarContent: some ToolbarContent {
        ToolbarItem(placement: .cancellationAction) {
            Button(action: {
                isPresented = false
            }) {
                Image(systemName: "xmark")
                    .foregroundColor(.white)
                    .fontWeight(.semibold)
            }
        }
    }
}

#Preview {
    NavigationStack {
        CreditView(isPresented: .constant(true))
            .environmentObject(CloudKitViewModel())
            .environmentObject(PaywallViewModel())
    }
}
