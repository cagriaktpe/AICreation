//
//  HapticsManager.swift
//  ImageGenerator
//
//  Created by Samet Çağrı Aktepe on 25.09.2024.
//

import SwiftUI

class HapticsManager {
    
    static let shared = HapticsManager() // Singleton
    
    private init() {}
    
    func notification(type: UINotificationFeedbackGenerator.FeedbackType) {
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(type)
    }
    
    func impact(style: UIImpactFeedbackGenerator.FeedbackStyle) {
        let generator = UIImpactFeedbackGenerator(style: style)
        generator.impactOccurred()
    }
}
