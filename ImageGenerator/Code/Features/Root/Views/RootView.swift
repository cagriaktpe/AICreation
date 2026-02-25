//
//  RootView.swift
//  ImageGenerator
//
//  Created by Samet Çağrı Aktepe on 23.09.2024.
//

import SwiftUI

struct RootView: View {
    
    @State private var selectedTab = 1
    
    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack {
                SearchView()
            }
            .tabItem {
                Label("Discover", systemImage: "magnifyingglass")
            }
            .tag(0)

            NavigationStack {
                GenerateView()
            }
            .tabItem {
                Label("Generator", systemImage: "photo")
            }
            .tag(1)

            NavigationStack {
                MyCreationsView()
                    .navigationBarTitleDisplayMode(.inline)
            }
            .tabItem {
                Label("My Creations", systemImage: "photo.stack")
            }
            .tag(2)
            
            NavigationStack {
                InfoView()
                    .navigationBarTitleDisplayMode(.inline)
            }
            .tabItem {
                Label("Info", systemImage: "info.circle")
            }
            .tag(3)
        }
    }
}

#Preview {
    RootView()
}
