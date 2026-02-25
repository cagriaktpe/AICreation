//
//  InfoView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 16.01.2025.
//

import SwiftUI

struct InfoView: View {
    
    var body: some View {
        List {
            aboutLayer
            myOtherAppsLayer
            usageSectionLayer
        }
        .navigationTitle("Info")
    }
}

extension InfoView {
    var aboutLayer: some View {
        Section {
            NavigationLink(destination: AboutView()) {
                InfoRowView(iconText: "info.circle.fill", labelText: "About", backgroundColor: Color.blue)
            }
        }
    }
    
    var myOtherAppsLayer: some View {
        Section {
            NavigationLink(destination: MyOtherAppsView()) {
                InfoRowView(iconText: "apps.iphone", labelText: "My Other Apps", backgroundColor: Color.pink)
            }
        }
    }
    
    var usageSectionLayer: some View {
        Section {
            privacyPolicyLayer
            termsOfServiceLayer
        }
    }
    
    var privacyPolicyLayer: some View {
        Link(destination: Constants.privacyPolicyURL) {
            HStack {
                InfoRowView(iconText: "lock.fill", labelText: "Privacy Policy", backgroundColor: Color.red)
                    .foregroundStyle(Color.primary)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.secondary.opacity(0.5))
                    .font(.footnote)
                    .fontWeight(.bold)
            }
        }
    }
    
    var termsOfServiceLayer: some View {
        Link(destination: Constants.termsOfUseURL) {
            HStack {
                InfoRowView(iconText: "figure.stand", labelText: "Terms of Use", backgroundColor: Color.orange)
                    .foregroundStyle(Color.primary)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.secondary.opacity(0.5))
                    .font(.footnote)
                    .fontWeight(.bold)
            }
        }
    }
}

#Preview {
    NavigationStack {
        InfoView()
    }
}
