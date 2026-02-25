//
//  PaywallViewModel.swift
//  ImageGenerator
//
//  Created by Samet Çağrı Aktepe on 3.11.2024.
//

import SwiftUI
import RevenueCat

// This VM is used in multiple views, try not to change published variables too often
class PaywallViewModel: ObservableObject {
    
    @Published var isSubcriptionActive = false
    @Published var offering: Offering? = nil
    
    init() {
        getCustomerInfo()
        getOfferings()
    }
    
    func getCustomerInfo() {
                
        Purchases.shared.getCustomerInfo { (purchaserInfo, error) in
                        
            if let error = error {
                print("Error: \(error)")
                return
            }
            
            if purchaserInfo?.entitlements.all["subscription-premium"]?.isActive == true {
                self.isSubcriptionActive = true
            }
        }
    }
    
    func getOfferings() {
        Purchases.shared.getOfferings { offerings, error in
                        
            if let error = error {
                print("Error: \(error)")
                return
            }

            guard let offerings = offerings else {
                print("No offerings")
                return
            }

            let currentOffering = offerings.offering(identifier: "subscription-offer")
            self.offering = currentOffering
        }
    }
    
    func purchasePackage(package: Package) async throws {
                
        do {
            let result = try await Purchases.shared.purchase(package: package)
            
            if result.userCancelled {
                print("User cancelled the purchase")
                return
            }
            
            if result.customerInfo.entitlements.all["subscription-premium"]?.isActive == true {
                print("User is premium")
                self.isSubcriptionActive = true
            } else {
                print("Purchase failed or user is not premium")
            }
            
        } catch {
            print("Purchase error: \(error)")
        }
    }
    
    func restorePurchases() {
        Purchases.shared.restorePurchases { (purchaserInfo, error) in
            if let error = error {
                print("Error: \(error)")
                return
            }
            
            if purchaserInfo?.entitlements.all["subscription-premium"]?.isActive == true {
                self.isSubcriptionActive = true
            }
        }
    }
}
