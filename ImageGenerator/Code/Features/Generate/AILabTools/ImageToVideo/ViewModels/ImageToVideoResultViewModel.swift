//
//  ImageToVideoResultViewModel.swift
//  ImageGenerator
//
//  Created by Samet Çağrı Aktepe on 6.07.2025.
//

import Foundation
import AVKit

final class ImageToVideoResultViewModel: ObservableObject {
    let player: AVPlayer
    let path: URL

    init(url: URL) {
        player = AVPlayer(url: url)
        path = url
    }
}
