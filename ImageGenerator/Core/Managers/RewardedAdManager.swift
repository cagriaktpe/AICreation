//
//  RewardedAdManager.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 13.04.2025.
//

import Foundation
import GoogleMobileAds

class RewardedAdManager: NSObject, FullScreenContentDelegate, ObservableObject {
    private var rewardedAd: RewardedAd?
    #if DEV
        private let adUnitID = "ca-app-pub-3940256099942544/1712485313"
    #else
        private let adUnitID = "YOUR_ADMOB_REWARDED_AD_UNIT_ID"
    #endif
    
    static let shared = RewardedAdManager()

    let dailyAdLimit = 3
    var adsWatchedToday: Int {
        get {
            UserDefaults.standard.integer(forKey: "adsWatchedToday")
        }
        set {
            UserDefaults.standard.set(newValue, forKey: "adsWatchedToday")
        }
    }
    var lastAdWatchDate: Date {
        get {
            UserDefaults.standard.object(forKey: "lastAdWatchDate") as? Date ?? Date.distantPast
        }
        set {
            UserDefaults.standard.set(newValue, forKey: "lastAdWatchDate")
        }
    }

    private override init() {
        super.init()
        
        Task {
            await loadAd()
        }
        
        let today = Calendar.current.startOfDay(for: Date())
        if Calendar.current.isDate(today, inSameDayAs: lastAdWatchDate) == false {
            adsWatchedToday = 0
            lastAdWatchDate = today
        }
    }

    func loadAd() async {
        do {
            rewardedAd = try await RewardedAd.load(
                with: adUnitID, request: Request())
            rewardedAd?.fullScreenContentDelegate = self
        } catch {
            print("Rewarded ad failed to load with error: \(error.localizedDescription)")
        }
    }

    func show(completion: @escaping (Int, Bool) -> Void) {
        guard adsWatchedToday < dailyAdLimit else {
            completion(0, true)
            return
        }

        guard let rewardedAd = rewardedAd else {
            return print("Ad wasn't ready.")
        }

        rewardedAd.present(from: nil) {
            self.adsWatchedToday += 1
            completion(1, false)
        }
    }

    /// Tells the delegate that the ad failed to present full screen content.
    func ad(_ ad: FullScreenPresentingAd, didFailToPresentFullScreenContentWithError error: Error) {
        print("Ad did fail to present full screen content.")
        
        Task {
            await loadAd()
        }
    }

    /// Tells the delegate that the ad will present full screen content.
    func adWillPresentFullScreenContent(_ ad: FullScreenPresentingAd) {
        print("Ad will present full screen content.")
    }

    /// Tells the delegate that the ad dismissed full screen content.
    func adDidDismissFullScreenContent(_ ad: FullScreenPresentingAd) {
        print("Ad did dismiss full screen content.")
    }
}
