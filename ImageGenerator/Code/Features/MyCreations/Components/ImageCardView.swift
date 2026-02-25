//
//  CardView.swift
//  ImageGenerator
//
//  Created by Samet Çağrı Aktepe on 27.09.2024.
//

import SwiftUI
import Kingfisher

struct ImageCardView: View {
    let image: CloudKitImage

    var body: some View {
        
        ZStack {
            NavigationLink(destination: ImageDetailView(image: image)) {
                EmptyView()
            }
            
            VStack(spacing: 0) {
                KFImage(image.imageURL)
                    .placeholder { _ in
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle())
                            .scaleEffect(1.5, anchor: .center)
                    }
                    .cancelOnDisappear(true)
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity)

                HStack {
                    Text(image.createdAt?.formatted(date: .abbreviated, time: .shortened) ?? "")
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
    }
}
