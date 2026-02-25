//
//  HairstyleChangerService.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 5.05.2025.
//

import SwiftUI

final class HairstyleChangerService {
    
    private var sslPinningManager: SSLPinningManager
    
    static let shared = HairstyleChangerService()
    
    private init() {
        self.sslPinningManager = SSLPinningManager(certificateFilename: "api.lab.ai")
    }
}


// MARK: - HELPER FUNCTIONS
extension HairstyleChangerService {
    
    func loadCertificate() {
        self.sslPinningManager = SSLPinningManager(certificateFilename: "api.lab.ai")
    }
}
