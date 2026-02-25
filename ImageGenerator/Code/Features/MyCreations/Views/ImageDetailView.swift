//
//  ImageDetailView.swift
//  ImageGenerator
//
//  Created by Samet Çağrı Aktepe on 27.09.2024.
//

import Kingfisher
import SwiftUI
import SwiftUIImageViewer

struct ImageDetailView: View {
    @Environment(\.dismiss) var dismiss

    @EnvironmentObject private var cloudKitVM: CloudKitViewModel

    let image: CloudKitImage

    @State private var showFullScreen: Bool = false
    @State private var showDeleteConfirmation: Bool = false
    @State private var uiImageToShare: UIImage? = nil

    var body: some View {
        ScrollView {
            VStack {
                imageSection
                imageDetails
            }
            .padding(.vertical, 16)
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar { toolbarContent }
        .fullScreenCover(isPresented: $showFullScreen) {
            if let image = uiImageToShare {
                SwiftUIImageViewer(image: Image(uiImage: image))
                    .overlay(alignment: .topTrailing) {
                        closeButton
                    }
            }
        }
        .confirmationDialog(Constants.deleteConfirmationTitle, isPresented: $showDeleteConfirmation) {
            Button("Delete", role: .destructive) {
                cloudKitVM.deleteImage(image: image, database: .publicDatabase)
                dismiss()
            }
        } message: {
            Text(Constants.deleteConfirmationImageMessage)
        }
        .onAppear {
            fetchImageData()
        }
    }
}

// MARK: - Components

extension ImageDetailView {
    private var imageSection: some View {
        KFImage(image.imageURL)
            .placeholder { _ in
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle())
                    .scaleEffect(1.5, anchor: .center)
            }
            .resizable()
            .scaledToFit()
            .frame(maxWidth: .infinity)
            .onTapGesture {
                showFullScreen = true
            }
    }

    private var imageDetails: some View {
        VStack(spacing: 8) {
            detailRow(title: "Created at: ", value: image.createdAt?.formatted(date: .abbreviated, time: .shortened) ?? "")

            if let prompt = image.prompt, !prompt.isEmpty {
                detailRow(title: "Prompt: ", value: prompt)
            }
            
            if let selectPrompt = image.selectPrompt, !selectPrompt.isEmpty {
                detailRow(title: "Select Prompt: ", value: selectPrompt)
            }
            
            if let searchPrompt = image.searchPrompt, !searchPrompt.isEmpty {
                detailRow(title: "Search Prompt: ", value: searchPrompt)
            }

            if let style = image.style, !style.isEmpty {
                detailRow(title: "Style: ", value: style)
            }

            if let generatorType = image.generatorType, !generatorType.isEmpty {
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
                Text("Image Detail")
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.primary)
            }

            ToolbarItem(placement: .topBarTrailing) {
                Menu {
                    if let image = uiImageToShare {
                        ShareLink(item: Image(uiImage: image), preview: SharePreview("Share your image", image: Image(uiImage: image))) {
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

    private var closeButton: some View {
        Button {
            showFullScreen = false
        } label: {
            Image(systemName: "xmark")
                .font(.headline)
        }
        .buttonStyle(.bordered)
        .clipShape(Circle())
        .padding(.vertical)
    }
}

// MARK: FUNCTIONS

extension ImageDetailView {
    private func fetchImageData() {
        guard let url = image.imageURL else { return }
        Task {
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                if let uiImage = UIImage(data: data) {
                    DispatchQueue.main.async {
                        self.uiImageToShare = uiImage
                    }
                }
            } catch {
                print("Failed to fetch image data: \(error)")
            }
        }
    }
}

#Preview {
    NavigationStack {
        ImageDetailView(image: CloudKitImage.dummy)
    }
}
