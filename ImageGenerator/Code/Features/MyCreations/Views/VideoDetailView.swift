//
//  VideoDetailView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 4.05.2025.
//

import AVKit
import SwiftUI

struct VideoDetailView: View {
    @Environment(\.dismiss) var dismiss

    @EnvironmentObject private var cloudKitVM: CloudKitViewModel

    let video: CloudKitVideo
    let playableURL: URL?

    @State private var showDeleteConfirmation: Bool = false

    var body: some View {
        ScrollView {
            VStack {
                videoSection
                imageDetails
            }
            .padding(.vertical, 16)
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar { toolbarContent }
        .confirmationDialog(Constants.deleteConfirmationTitle, isPresented: $showDeleteConfirmation) {
            Button("Delete", role: .destructive) {
                cloudKitVM.deleteVideo(video: video, database: .publicDatabase)
                dismiss()
            }
        } message: {
            Text(Constants.deleteConfirmationVideoMessage)
        }
    }
}

// MARK: - Components

extension VideoDetailView {
    
    @ViewBuilder
    private var videoSection: some View {
        if let videoURL = playableURL {
            let player = AVPlayer(url: videoURL)
            VideoPlayer(player: player)
                .aspectRatio(VideoHelper.shared.getVideoAspectRatio(from: videoURL) ?? 16/9, contentMode: .fit)
                .frame(maxWidth: .infinity)
        }
    }

    private var imageDetails: some View {
        VStack(spacing: 8) {
            detailRow(title: "Created at: ", value: video.createdAt?.formatted(date: .abbreviated, time: .shortened) ?? "")

            if let generatorType = video.generatorType, !generatorType.isEmpty {
                detailRow(title: "Generator Type: ", value: generatorType)
            }
        }
        .padding()
    }

    private func detailRow(title: String, value: String) -> some View {
        HStack {
            Text(title)
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundStyle(.secondary)

            Spacer()

            Text(value)
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundStyle(.primary)
        }
    }

    private var toolbarContent: some ToolbarContent {
        Group {
            ToolbarItem(placement: .principal) {
                Text("Video Detail")
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.primary)
            }

            ToolbarItem(placement: .topBarTrailing) {
                Menu {
                    if let url = playableURL {
                        ShareLink(item: url) {
                            Label("Share", systemImage: "square.and.arrow.up")
                        }
                    }

                    Button(role: .destructive) {
                        showDeleteConfirmation = true
                    } label: {
                        Label("Delete", systemImage: "trash")
                    }
                } label: {
                    Image(systemName: "ellipsis")
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        VideoDetailView(video: CloudKitVideo.dummy, playableURL: nil)
    }
}
