//
//  ImageToVideoResultView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 19.04.2025.
//

import AVKit
import SwiftUI

struct ImageToVideoResultView: View {
    @Environment(\.dismiss) var dismiss

    @StateObject private var vm: ImageToVideoResultViewModel

    @State private var aspectRatio: CGFloat = 16 / 9
    
    init(path: URL) {
        _vm = StateObject(wrappedValue: ImageToVideoResultViewModel(url: path))
    }

    var body: some View {
        content
            .scrollIndicators(.hidden)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { toolbarContent }
    }
}

// MARK: - SUB VIEWS

extension ImageToVideoResultView {
    var content: some View {
        ScrollView {
            VStack(spacing: 28) {
                videoSection

                VStack {
                    shareButton

                    Text("Click the video to play it. Video can not be automatically played at this time.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .multilineTextAlignment(.leading)
                }
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
    }

    @ViewBuilder
    var videoSection: some View {
        VideoPlayer(player: vm.player)
            .aspectRatio(VideoHelper.shared.getVideoAspectRatio(from: vm.path) ?? 16 / 9, contentMode: .fit)
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    _ = try? AVAudioSession.sharedInstance().setCategory(AVAudioSession.Category.playback, mode: .default, options: .mixWithOthers)
                    vm.player.play()

                    NotificationCenter.default.addObserver(forName: .AVPlayerItemDidPlayToEndTime, object: vm.player.currentItem, queue: .main) { _ in
                        vm.player.seek(to: .zero)
                        vm.player.play()
                    }
                }
            }
    }

    var toolbarContent: some ToolbarContent {
        ToolbarItem(placement: .topBarLeading) {
            Button {
                dismiss()
            } label: {
                Image(systemName: "xmark")
            }
        }
    }

    @ViewBuilder
    var shareButton: some View {
        ShareLink(item: vm.path) {
            HStack {
                Text("Share Your Video")

                Image(systemName: "square.and.arrow.up.fill")
            }
            .padding()
            .frame(maxWidth: .infinity)
            .foregroundStyle(.white.gradient)
            .background(Color.accentColor.gradient)
            .cornerRadius(8)
        }
    }
}
