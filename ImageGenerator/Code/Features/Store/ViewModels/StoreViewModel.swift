//
//  StoreViewModel.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 6.04.2025.
//

import Foundation
import RevenueCat

final class StoreViewModel: ObservableObject {
    
    @Published var currentOffering: Offering?
    @Published var packages: [Package] = []
    @Published var selectedPackage: Package? = nil
    @Published var isLoading: Bool = false
    
    let popularId = "standard"
    
    init() {
        getOfferings()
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

            let currentOffering = offerings.offering(identifier: "packages")
            self.currentOffering = currentOffering
            
            guard let currentOffering = currentOffering else {
                print("No current offering")
                return
            }
            
            self.packages = currentOffering.availablePackages
            self.selectedPackage = currentOffering.availablePackages[1]
        }
    }
    
    func purchase(completion: @escaping (Int) -> Void) {
        guard let selectedPackage = selectedPackage else { return }
        
        isLoading = true
        
        Purchases.shared.purchase(package: selectedPackage) { transaction, customerInfo, error, userCancelled in
            
            self.isLoading = false
            
            if let error = error {
                print("Error: \(error)")
                return
            }
            
            if userCancelled {
                print("User cancelled")
                return
            }
            
            
            // if the purchase is successful, print what the user has purchased
            guard let productIdentifier = transaction?.productIdentifier else {
                print("No product identifier")
                return
            }
            
            let creditAmount = self.getCreditAmountByPackageIdentifier(identifier: productIdentifier)
            
            completion(creditAmount)
        }
    }
    
    private func getCreditAmountByPackageIdentifier(identifier: String) -> Int {
        switch identifier {
        case "com.sametcagriaktepe.ImageGenerator.starterPack":
            return 50
        case "com.sametcagriaktepe.ImageGenerator.standardPack":
            return 250
        case "com.sametcagriaktepe.ImageGenerator.premiumPack":
            return 1000
        case "com.sametcagriaktepe.ImageGenerator.superPack":
            return 5000
        default:
            return 0
        }
    }
}
    
