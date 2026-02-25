//
//  PaywallSliderItem.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 14.05.2025.
//

import SwiftUI

enum PaywallSliderItem: Int, CaseIterable, Identifiable {
    case first
    case second
    case third
    case fourth
    case fifth
    
    var id: String {
        UUID().uuidString
    }
    
    var title: String {
        switch self {
        case .first:
            return "Create Art from Words"
        case .second:
            return "Cartoon Yourself"
        case .third:
            return "Change Face Expression"
        case .fourth:
            return "Swap Your Age"
        case .fifth:
            return "Bring Photos to Life"
        }
    }
    
    var description: String {
        switch self {
        case .first:
            return "New, fast, powerful, and beautiful"
        case .second:
            return "Create your own cartoon version"
        case .third:
            return "Put a smile on your face"
        case .fourth:
            return "Wise or young, you choose"
        case .fifth:
            return "Turn your photos into videos"
        }
    }
    
    var image: Image {
        switch self {
        case .first:
            return Image("paywall-text")
        case .second:
            return Image("paywall-cartoon")
        case .third:
            return Image("paywall-face")
        case .fourth:
            return Image("paywall-age")
        case .fifth:
            return Image("paywall-video")
        }
    }
    
    func next() -> PaywallSliderItem? {
        if self == .allCases.last {
            return .first
        }
        return PaywallSliderItem(rawValue: self.rawValue + 1)
    }
    
    func previous() -> PaywallSliderItem? {
        if self == .first {
            return .allCases.last
        }
        return PaywallSliderItem(rawValue: self.rawValue - 1)
    }
}
