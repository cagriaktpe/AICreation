//
//  Constants.swift
//  ImageGenerator
//
//  Created by Samet Çağrı Aktepe on 5.12.2024.
//

import Foundation

class Constants {
    // MARK: - API Keys
    static let stabilityApiKey = "YOUR_STABILITY_AI_API_KEY"
    static let ailabApiKey = "YOUR_AILAB_API_KEY"
    
    // MARK: Links
    static let privacyPolicyURL = URL(string: "https://sites.google.com/view/aicreation-privacy-policy/home?pli=1")!
    static let termsOfUseURL = URL(string: "https://www.apple.com/legal/internet-services/itunes/dev/stdeula/")!
    
    // MARK: - Alert Messages
    static let deleteConfirmationTitle = "You are about to delete"
    static let deleteConfirmationImageMessage = "Are you sure you want to delete this image forever?"
    static let deleteConfirmationVideoMessage = "Are you sure you want to delete this video forever?"
    
    // MARK: - StabilityAI CREDITS
    static let promptCreditAmount = 3
    static let fastUpscaleCreditAmount = 1
    static let creativeUpscaleCreditAmount = 25
    static let searchAndRecolorCreditAmount = 5
    static let searchAndReplaceCreditAmount = 4
    static let removeBackgroundCreditAmount = 2
    static let structureCreditAmount = 3
    static let imageToVideoCreditAmount = 15
    
    // MARK: - AILabTools CREDITS
    static let cartoonCreditAmount = 6
    static let genderSwapCreditAmount = 5
    static let ageSwapCreditAmount = 5
    static let faceExpressionCreditAmount = 7
    static let faceSwapCreditAmount = 5
}
