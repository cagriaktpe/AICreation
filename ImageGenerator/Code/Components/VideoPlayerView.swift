//
//  VideoPlayerView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 16.03.2025.
//

import AVKit
import SwiftUI

struct VideoPlayerView: View {
    let url: URL
    @State private var player: AVPlayer
    @State private var aspectRatio: CGFloat = 1.0
        
    init(url: URL) {
        self._player = State(initialValue: AVPlayer(url: url))
        self.url = url
    }

    var body: some View {
        VideoPlayer(player: player)
            .aspectRatio(aspectRatio, contentMode: .fit)
            .cornerRadius(8)
            .onAppear {
                _ = try? AVAudioSession.sharedInstance().setCategory(AVAudioSession.Category.playback, mode: .default, options: .mixWithOthers)
                player.play()
                
                NotificationCenter.default.addObserver(forName: .AVPlayerItemDidPlayToEndTime, object: player.currentItem, queue: .main) { _ in
                    player.seek(to: .zero)
                    player.play()
                }
            }
            .allowsHitTesting(false)
            .onAppear {
                aspectRatio = VideoHelper.shared.getVideoAspectRatio(from: url) ?? 1.0
            }
    }
}
