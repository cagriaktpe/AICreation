//
//  ImageGeneratorApp.swift
//  ImageGenerator
//
//  Created by Samet Çağrı Aktepe on 14.09.2024.
//

import RevenueCat
import SwiftUI

@main
struct ImageGeneratorApp: App {
    
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate

    @StateObject private var generateVM = GenerateViewModel()
    @StateObject private var paywallVM = PaywallViewModel()
    @StateObject private var cloudKitVM = CloudKitViewModel()
    
    @AppStorage("isFirstLaunch") private var isFirstLaunch: Bool = true
    
    @State private var showOnboarding = false

    init() {
        Purchases.logLevel = .debug
        Purchases.configure(withAPIKey: "appl_eOPoLQqevVGcOfrNzWmfbStjfzn")
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(generateVM)
                .environmentObject(paywallVM)
                .environmentObject(cloudKitVM)
                .fullScreenCover(isPresented: $isFirstLaunch) {
                    OnboardingView(isPresented: $showOnboarding)
                }
                .onAppear {
                    if isFirstLaunch {
                        showOnboarding = true
                    }
                }
        }
    }
}
