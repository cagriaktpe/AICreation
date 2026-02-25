//
//  ProfileView.swift
//  ImageGenerator
//
//  Created by Samet Çağrı Aktepe on 3.11.2024.
//

import SwiftUI
import RevenueCat

struct ProfileView: View {
    
    @EnvironmentObject var paywallViewModel: PaywallViewModel
    
    @Binding var isPresented: Bool
    
    var body: some View {
        VStack {
            Text("Profile")
                .font(.title)
                .padding()
            
            Text("User Profile")
                .font(.subheadline)
                .padding()
            
            if paywallViewModel.isSubcriptionActive {
                Text("You are a premium user")
            } else {
                Button("Get Premium") {
                    paywallViewModel.isSubcriptionActive = false
                }
            }
            
            Button(action: {
                Purchases.shared.restorePurchases { (purchaserInfo, error) in
                    if let error = error {
                        print("Error: \(error)")
                        return
                    }
                    
                    if purchaserInfo?.entitlements.all["pro"]?.isActive == true {
                        paywallViewModel.isSubcriptionActive = true
                    }
                }
            }) {
                Text("Restore Purchases")
            }
        }
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Close") {
                    isPresented = false
                }
            }
        }
    }
}

#Preview {
    ProfileView(isPresented: .constant(true))
}
