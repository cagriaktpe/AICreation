//
//  VideoCardView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 4.05.2025.
//

import AVKit
import CloudKit
import SwiftUI

struct VideoCardView: View {
    let video: CloudKitVideo
    @State private var savedVideoURL: URL?

    var body: some View {
        ZStack {
            if let savedVideoURL {
                NavigationLink(destination: VideoDetailView(video: video, playableURL: savedVideoURL)) {
                    EmptyView()
                }
            }

            VStack(spacing: 0) {
                if let videoURL = savedVideoURL {
                    let player = AVPlayer(url: videoURL)
                    VideoPlayer(player: player)
                        .aspectRatio(VideoHelper.shared.getVideoAspectRatio(from: videoURL) ?? 16 / 9, contentMode: .fit)
                        .frame(maxWidth: .infinity)
                        .allowsHitTesting(false)
                }

                HStack {
                    Text(video.createdAt?.formatted(date: .abbreviated, time: .shortened) ?? "")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundStyle(.secondary)

                    Spacer()

                    Rectangle()
                        .fill(Color.accentColor.opacity(0.2))
                        .frame(width: 50, height: 30)
                        .cornerRadius(6)
                        .overlay {
                            Text("GO")
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .foregroundStyle(Color.accentColor)
                        }
                }
                .padding()
            }
            .background(.ultraThickMaterial)
            .cornerRadius(8)
        }
        .overlay(alignment: .topTrailing) {
            if let _ = savedVideoURL {
                Image(systemName: "video.fill")
                    .font(.title2)
                    .foregroundStyle(.tint)
                    .padding()
            }
        }
        .onAppear {
            if let videoURL = video.videoURL {
                VideoHelper.shared.downloadVideo(from: videoURL, name: video.record.recordID.recordName) { returnedURL in
                    if let returnedURL = returnedURL {
                        savedVideoURL = returnedURL
                    } else {
                        print("Video URL alınamadı.")
                    }
                }
            }
        }
    }
}

#Preview {
    let url = URL(string: "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4")
    return VideoCardView(video: CloudKitVideo(videoURL: url, createdAt: Date(), generatorType: "test", record: CKRecord(recordType: "test")))
}
