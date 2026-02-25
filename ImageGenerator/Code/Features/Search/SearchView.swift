//
//  SearchView.swift
//  ImageGenerator
//
//  Created by Samet Çağrı Aktepe on 11.10.2024.
//

import SwiftUI

struct ImageStruct: Hashable {
    let image: ImageResource
    let prompt: String
    let style: PhotoStyles
}

struct SearchView: View {
    let images: [ImageStruct] = [
        ImageStruct(image: ImageResource(name: "man", bundle: Bundle.main), prompt: "An european man with a jacket on a street", style: .cinematic),
        ImageStruct(image: ImageResource(name: "north-man", bundle: Bundle.main), prompt: "A northen man. Middle ages", style: .cinematic),
        ImageStruct(image: ImageResource(name: "archer", bundle: Bundle.main), prompt: "A archer middle ages", style: .cinematic),
        ImageStruct(image: ImageResource(name: "waifu", bundle: Bundle.main), prompt: "Waifu with white hair, green eyes", style: .anime),
        ImageStruct(image: ImageResource(name: "kaneki", bundle: Bundle.main), prompt: "Kaneki Ken, Tokyo Ghoul", style: .anime),
        ImageStruct(image: ImageResource(name: "digital_woman", bundle: Bundle.main), prompt: "Black haired woman with a gun, 2080s", style: .digitalArt),
        ImageStruct(image: ImageResource(name: "car", bundle: Bundle.main), prompt: "Black car", style: .cinematic),
        ImageStruct(image: ImageResource(name: "woman_warrior", bundle: Bundle.main), prompt: "Woman Warrior", style: .pixelArt),
        ImageStruct(image: ImageResource(name: "izmir", bundle: Bundle.main), prompt: "A girl smiling on the street", style: .digitalArt),
        ImageStruct(image: ImageResource(name: "pikachu", bundle: Bundle.main), prompt: "Pikachu in a fight", style: .pixelArt),
        ImageStruct(image: ImageResource(name: "japan", bundle: Bundle.main), prompt: "Japan woman", style: .anime),
        ImageStruct(image: ImageResource(name: "ataturk", bundle: Bundle.main), prompt: "Man 1920s", style: .analogFilm),
        ImageStruct(image: ImageResource(name: "landscape", bundle: Bundle.main), prompt: "A nice view tower", style: .digitalArt),
        ImageStruct(image: ImageResource(name: "agent-woman", bundle: Bundle.main), prompt: "Agent Woman", style: .cinematic),
        ImageStruct(image: ImageResource(name: "pokemon", bundle: Bundle.main), prompt: "Pokemon", style: .pixelArt),
        ImageStruct(image: ImageResource(name: "anime", bundle: Bundle.main), prompt: "A girl standing in a forest", style: .anime),
    ]

    @State private var show: Bool = false
    @State private var selectedImage: ImageResource? = nil
    @State private var selectedImagePrompt: String? = nil
    @State private var selectedImageStyle: PhotoStyles? = nil

    @Namespace fileprivate var namespace

    var body: some View {
        ScrollView {
            LazyVGrid(columns: Array(repeating: GridItem(), count: 2)) {
                VStack {
                    createGrid(for: images.filter { !isHeavy($0) })
                    Spacer()
                }
                .zIndex(images.contains(where: isHeavy) ? 0 : 1)

                VStack {
                    createGrid(for: images.filter { isHeavy($0) })
                    Spacer()
                }
                .zIndex(images.contains(where: isHeavy) ? 1 : 0)
            }
        }
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Discover")
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.primary)
            }

            ToolbarItem(placement: .confirmationAction) {
                if let selectedImage = selectedImage {
                    ShareLink(item: Image(selectedImage), preview: SharePreview("Share your image", image: Image(selectedImage)))
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .scrollIndicators(.hidden)
        .padding(.horizontal, 10)
        .overlay {
            if show {
                if let selectedImage = selectedImage {
                    FullscreenImageView(imageN: selectedImage, prompt: selectedImagePrompt ?? "", style: selectedImageStyle ?? .anime, show: $show, nameSpace: namespace)
                        .onDisappear {
                            self.selectedImage = nil
                        }
                }
            }
        }
    }
}

// MARK: FUNCTIONS

extension SearchView {
    func createGrid(for filteredImages: [ImageStruct]) -> some View {
        ForEach(filteredImages, id: \.self) { imageModel in
            GridRow {
                Image(imageModel.image)
                    .resizable()
                    .scaledToFit()
                    .clipShape(.rect(cornerRadius: 12))
                    .matchedGeometryEffect(id: imageModel.image, in: namespace)
                    .zIndex(selectedImage == imageModel.image ? 1 : 0)
            }
            .onTapGesture {
                withAnimation(.spring(duration: 0.5)) {
                    selectedImage = imageModel.image
                    selectedImagePrompt = imageModel.prompt
                    selectedImageStyle = imageModel.style
                    show.toggle()
                }
            }
        }
    }

    func isHeavy(_ image: ImageStruct) -> Bool {
        if let index = images.firstIndex(of: image) {
            return index % 2 == 1
        } else {
            return false
        }
    }
}

struct FullscreenImageView: View {
    var imageN: ImageResource
    let prompt: String
    let style: PhotoStyles
    @Binding var show: Bool
    var nameSpace: Namespace.ID

    @State private var showDetail = false

    var body: some View {
        ZStack {
            GeometryReader { proxy in
                Image(imageN)
                    .resizable()
                    .scaledToFit()
                    .matchedGeometryEffect(id: imageN, in: nameSpace)
                    .overlay(alignment: .bottom) {
                        VStack(alignment: .leading, spacing: 0) {
                            HStack(alignment: .top) {
                                if showDetail {
                                    VStack(alignment: .leading, spacing: 10) {
                                        Text("Prompt: \(prompt)")

                                        Text("Style: \(style.rawValue)")
                                    }
                                }
                                
                                Spacer()

                                Button(action: {
                                    withAnimation(.easeInOut) {
                                        showDetail.toggle()
                                    }
                                }) {
                                    Image(systemName: "chevron.up")
                                        .font(.headline)
                                        .foregroundStyle(.primary)
                                        .rotationEffect(.degrees(showDetail ? 180 : 0))
                                        .animation(.easeInOut, value: showDetail)
                                }
                            }
                            .font(.headline)
                            .foregroundStyle(.primary)
                            .padding(8)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(.ultraThinMaterial)
                        }
                    }
                    .frame(width: proxy.size.width, height: proxy.size.height)
                    .onTapGesture {
                        withAnimation(.spring(duration: 0.3)) {
                            show = false
                        }
                    }
            }
        }
        .background(.thinMaterial)
        .ignoresSafeArea()
    }
}

#Preview {
    NavigationStack {
        SearchView()
    }
}
