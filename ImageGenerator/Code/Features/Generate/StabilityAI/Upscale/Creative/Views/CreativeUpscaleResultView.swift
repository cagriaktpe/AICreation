//
//  CreativeUpscaleResultView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 31.03.2025.
//

import SwiftUI
import SwiftUIImageViewer

struct CreativeUpscaleResultView: View {
    @Environment(\.dismiss) private var dismiss

    @StateObject var vm: CreativeUpscaleResultViewModel

    @State private var showFullScreen = false

    let isIpad = UIDevice.current.userInterfaceIdiom == .pad

    init(creativeUpscaleVM: CreativeUpscaleViewModel) {
        _vm = StateObject(wrappedValue: CreativeUpscaleResultViewModel(image: creativeUpscaleVM.resultImage))
    }

    var body: some View {
        ZStack {
            content
        }
        .scrollIndicators(.hidden)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar { toolbarContent }
        .fullScreenCover(isPresented: $showFullScreen) {
            SwiftUIImageViewer(image: Image(uiImage: vm.image ?? UIImage(named: "pikachu")!))
                .overlay(alignment: .topTrailing) {
                    closeButton
                }
        }
    }
}

// MARK: - SUB VIEWS

extension CreativeUpscaleResultView {
    var content: some View {
        ScrollView {
            VStack(spacing: 28) {
                imageSection

                buttonsSection
                    .frame(maxWidth: .infinity)

                saveButton
            }
            .padding(.horizontal)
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

    var imageSection: some View {
        Image(uiImage: vm.image ?? UIImage(named: "pikachu")!)
            .resizable()
            .scaledToFit()
            .frame(height: isIpad ? UIScreen.main.bounds.height / 3.2 : UIScreen.main.bounds.height / 2)
            .contentShape(Rectangle())
            .clipShape(RoundedRectangle(cornerRadius: 10))
    }

    var buttonsSection: some View {
        HStack {
            SquareButtonView(imageName: "arrow.up.left.and.arrow.down.right", caption: "Enlarge Image") {
                showFullScreen.toggle()
            }
            .frame(maxWidth: .infinity)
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

    @ViewBuilder
    var saveButton: some View {
        if let image = vm.image {
            ShareLink(item: Image(uiImage: image), preview: SharePreview("Share your image", image: Image(uiImage: image)), label: {
                HStack {
                    Text("Share Your Image")

                    Image(systemName: "square.and.arrow.up.fill")
                }
                .padding()
                .frame(maxWidth: .infinity)
                .foregroundStyle(.white.gradient)
                .background(Color.accentColor.gradient)
                .cornerRadius(8)
            })
        }
    }
}

#Preview {
    NavigationStack {
        CreativeUpscaleResultView(creativeUpscaleVM: CreativeUpscaleViewModel())
    }
}
