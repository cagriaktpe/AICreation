//
//  MyCreationsView.swift
//  ImageGenerator
//
//  Created by Samet Çağrı Aktepe on 27.09.2024.
//

import SwiftUI

struct MyCreationsView: View {
    
    @EnvironmentObject private var cloudKitVM: CloudKitViewModel
    
    @State private var showUnavailableProfileView = false
        
    var body: some View {
        ZStack {
            List {
                ForEach(cloudKitVM.videos.sorted(by: { $0.createdAt ?? Date() > $1.createdAt ?? Date() }), id: \.self) { video in
                    VideoCardView(video: video)
                }
                .listRowSeparator(.hidden)
                
                ForEach(cloudKitVM.images.sorted(by: { $0.createdAt ?? Date() > $1.createdAt ?? Date() }), id: \.self) { image in
                    ImageCardView(image: image)
                }
                .listRowSeparator(.hidden)
            }
            .listStyle(.plain)
            .listSectionSeparator(.hidden)
            .refreshable {
                await cloudKitVM.fetchMedia()
            }
            
            if cloudKitVM.images.isEmpty && cloudKitVM.videos.isEmpty {
                VStack {
                    Image(systemName: "photo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                        .foregroundStyle(.secondary)
                        .padding(.bottom, 10)
                    
                    Text("You haven't created any images or videos yet.")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .fullScreenCover(isPresented: $showUnavailableProfileView) {
            NavigationStack {
                ProfileView(isPresented: $showUnavailableProfileView)
            }
        }
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("My Creations")
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.primary)
            }
        }
    }
}

#Preview {
    NavigationStack {
        MyCreationsView()
    }
}
