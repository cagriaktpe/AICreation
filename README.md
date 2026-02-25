# ImageGenerator

An iOS application that lets users generate and edit images using AI, powered by [Stability AI](https://stability.ai/) and [AILab Tools](https://www.ailabapi.com/).

## Features

- **Text-to-Image Generation** – Create images from a text prompt using Stability AI
- **Image Upscaling** – Fast and creative upscale options
- **Image Editing**
  - Search & Recolor
  - Search & Replace
  - Remove Background
  - Structure Control
- **Portrait Effects** (AILab Tools)
  - Cartoon / Anime style
  - Gender Swap
  - Age Swap
  - Face Expression Editor
  - Face Swap
- **Image to Video** – Animate a still image into a short video
- **My Creations** – Save and manage all generated images & videos locally (Core Data)
- **Credits System** – Each operation costs a certain number of credits; watch rewarded ads to earn more
- **Firebase Push Notifications** – Integrated with Firebase Cloud Messaging

## Tech Stack

- **Language:** Swift
- **UI:** SwiftUI
- **Storage:** Core Data
- **Backend Services:** Stability AI API, AILab Tools API
- **Firebase:** FirebaseCore, FirebaseMessaging
- **Ads:** Google Mobile Ads (AdMob)
- **Animations:** Lottie

## Getting Started

### Prerequisites

- Xcode 15+
- iOS 17+ deployment target
- Active API keys for:
  - [Stability AI](https://platform.stability.ai/)
  - [AILab Tools](https://www.ailabapi.com/)
  - [Firebase](https://console.firebase.google.com/) project with push notifications enabled
  - [Google AdMob](https://admob.google.com/) app

### Setup

1. **Clone the repository**

   ```bash
   git clone https://github.com/cagriaktpe/ImageGenerator.git
   cd ImageGenerator
   ```

2. **Configure API keys**

   Open `ImageGenerator/Core/Constants.swift` and replace the placeholder values with your own keys:

   ```swift
   static let stabilityApiKey = "YOUR_STABILITY_AI_API_KEY"
   static let ailabApiKey     = "YOUR_AILAB_API_KEY"
   ```

3. **Add Firebase configuration**

   - Download your `GoogleService-Info.plist` from the Firebase Console.
   - Place it at `ImageGenerator/GoogleService-Info.plist` (the file is git-ignored; use the provided `GoogleService-Info.plist.example` as a reference).

4. **Configure AdMob**

   - In `ImageGenerator/Info.plist`, replace `YOUR_ADMOB_APP_ID` with your AdMob App ID.
   - In `ImageGenerator/Core/Managers/RewardedAdManager.swift`, replace `YOUR_ADMOB_REWARDED_AD_UNIT_ID` with your rewarded ad unit ID.

5. **Open in Xcode and run**

   ```bash
   open ImageGenerator.xcodeproj
   ```

## Project Structure

```
ImageGenerator/
├── Core/
│   ├── AppDelegate.swift
│   ├── Constants.swift          # API keys and app-wide constants (fill in your keys)
│   ├── Extensions/
│   ├── Helpers/
│   ├── Managers/                # HapticsManager, RewardedAdManager, SSLPinningManager
│   ├── Networking/              # API endpoint definitions
│   └── Services/                # StabilityAI & AILabTools service layers
└── Code/
    ├── Components/              # Reusable SwiftUI components
    ├── Features/                # Screen-level feature modules
    ├── Styles/
    └── Utilities/
```

## License

This project is licensed under the [MIT License](LICENSE). Please review the terms of service of the third-party APIs before using them in production.
