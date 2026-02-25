//
//  EditCategoriesView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 1.04.2025.
//

import SwiftUI

struct EditCategoriesView: View {
    
    @State private var showSearchAndRecolorView = false
    @State private var showSearchAndReplaceView = false
    @State private var showRemoveBackgroundView = false
    
    var body: some View {
        ScrollView {
            content
        }
        .navigationTitle("Edit")
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $showSearchAndRecolorView) {
            SearchAndRecolorView()
        }
        .navigationDestination(isPresented: $showSearchAndReplaceView) {
            SearchAndReplaceView()
        }
        .navigationDestination(isPresented: $showRemoveBackgroundView) {
            RemoveBackgroundView()
        }
    }
}

// MARK: - SUB VIEWS
extension EditCategoriesView {
    var content: some View {
        VStack(spacing: 16) {
            Text("Choose your favorite")
                .font(.title)
                .fontWeight(.semibold)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            Button(action: {
                showSearchAndReplaceView.toggle()
            }) {
                let url = URL(fileURLWithPath: Bundle.main.path(forResource: "search-and-replace", ofType: "mp4")!)
                
                VStack(spacing: 8) {
                    VideoPlayerView(url: url)
                    
                    Text("Search and Replace")
                        .font(.headline)
                        .fontWeight(.semibold)
                }
            }
            .tint(.primary)

            Button(action: {
                showSearchAndRecolorView.toggle()
            }) {
                let url = URL(fileURLWithPath: Bundle.main.path(forResource: "search-and-recolor", ofType: "mp4")!)
                
                VStack(spacing: 8) {
                    VideoPlayerView(url: url)
                    
                    Text("Search and Recolor")
                        .font(.headline)
                        .fontWeight(.semibold)
                }
            }
            .tint(.primary)

            Button(action: {
                showRemoveBackgroundView.toggle()
            }) {
                let url = URL(fileURLWithPath: Bundle.main.path(forResource: "remove-background", ofType: "mp4")!)
                
                VStack(spacing: 8) {
                    VideoPlayerView(url: url)
                    
                    Text("Remove Background")
                        .font(.headline)
                        .fontWeight(.semibold)
                }
            }
            .tint(.primary)
        }
        .padding()
    }
}

#Preview {
    NavigationStack {
        EditCategoriesView()
    }
}
