//
//  PaywallView.swift
//  ImageGenerator
//
//  Created by Samet Çağrı Aktepe on 3.11.2024.
//

//TODO: RECOLORED FOR WHITE MODE

import RevenueCat
import SwiftUI

struct PaywallView: View {
    @Environment(\.dismiss) var dismiss

    @EnvironmentObject var vm: PaywallViewModel

    @State private var selectedSliderItem: PaywallSliderItem? = .first
    @State private var timer = Timer.publish(every: 5, on: .main, in: .common).autoconnect()
    @State private var isGoingBackward = false
    @State private var isPurchasing = false

    @Binding var isPresented: Bool
    
    let scrollId: String = UUID().uuidString

    var body: some View {
        ZStack {
            ScrollViewReader { proxy in
                ScrollView {
                    ZStack {
                        GeometryReader { geo in
                            ZStack {
                                if let item = selectedSliderItem {
                                    PaywallSliderItemView(item: item)
                                        .id(item.id)
                                        .frame(width: geo.size.width, height: geo.size.height)
                                        .contentShape(Rectangle())
                                        .transition(
                                            .asymmetric(
                                                insertion: .move(edge: isGoingBackward ? .leading : .trailing),
                                                removal: .move(edge: isGoingBackward ? .trailing : .leading)
                                            )
                                        )
                                        .onTapGesture { location in
                                            restartTimer()
                                            
                                            let tapX = location.x
                                            let width = geo.size.width

                                            if tapX < width / 2 {
                                                isGoingBackward = true
                                                withAnimation(.spring) {
                                                    selectedSliderItem = selectedSliderItem?.previous()
                                                }
                                            } else {
                                                isGoingBackward = false
                                                withAnimation(.spring) {
                                                    selectedSliderItem = selectedSliderItem?.next()
                                                }
                                            }
                                        }
                                }
                            }
                        }

                        content(proxy: proxy)
                    }
                    .id(scrollId)
                }
                .scrollIndicators(.hidden)
                .background(background)
            }
            
            if isPurchasing {
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle(tint: Color.white))
                    .scaleEffect(1.5)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color.black.opacity(0.5))
            }
        }
        .ignoresSafeArea(.all)
        .toolbarBackground(.hidden, for: .navigationBar)
        .toolbar { toolbarContent }
        .onReceive(timer) { _ in
            guard vm.offering != nil else { return }
            withAnimation(.spring) {
                selectedSliderItem = selectedSliderItem?.next()
            }
        }
        
    }
}

// MARK: SECTIONS

extension PaywallView {
    var background: some View {
        ZStack {
            LinearGradient(
                colors: [Color("FancyWhite").opacity(0.1), Color("FancyPurple"), Color("FancyPink")],
                startPoint: .top,
                endPoint: .init(x: 0.5, y: 1.2)
            )

            LinearGradient(
                colors: [Color.black.opacity(0.1), Color.black.opacity(1)],
                startPoint: .bottom,
                endPoint: .top
            )
        }
        .rotationEffect(Angle(degrees: 180))
    }

    @ViewBuilder
    func content(proxy: ScrollViewProxy) -> some View {
        if #available(iOS 17.0, *) {
            VStack {
                Spacer()
                    .frame(height: UIScreen.main.bounds.height / 1.9)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        if let availablePackages = vm.offering?.availablePackages {
                            ForEach(availablePackages) { package in
                                OfferView(package: package) {
                                    Task {
                                        do {
                                            isPurchasing = true
                                            try await vm.purchasePackage(package: package)
                                            isPurchasing = false
                                        } catch {
                                            print("Purchase failed: \(error.localizedDescription)")
                                        }
                                    }
                                }
                                .frame(width: UIScreen.main.bounds.width - 48)
                            }
                        }
                    }
                    .scrollTargetLayout()
                }
                .scrollIndicators(.hidden)
                .scrollTargetBehavior(.viewAligned)
                .contentMargins(.horizontal, 24, for: .scrollContent)
                
                Image("paywall-group-images")
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 24)
                
                altDescription
                
                buttons(proxy: proxy)
            }
            .padding(.bottom, 16)
        } else {
            VStack {
                Spacer()
                    .frame(height: UIScreen.main.bounds.height / 1.9)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        if let availablePackages = vm.offering?.availablePackages {
                            ForEach(availablePackages) { package in
                                OfferView(package: package) {
                                    Task {
                                        do {
                                            isPurchasing = true
                                            try await vm.purchasePackage(package: package)
                                            isPurchasing = false
                                        } catch {
                                            print("Purchase failed: \(error.localizedDescription)")
                                        }
                                    }
                                }
                            }
                            .frame(width: UIScreen.main.bounds.width - 48)
                        }
                    }
                }
                .scrollIndicators(.hidden)
                
                Image("paywall-group-images")
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 24)
                
                altDescription
                
                buttons(proxy: proxy)
            }
            .padding(.bottom, 16)
        }
    }

    var toolbarContent: some ToolbarContent {
        ToolbarItem(placement: .topBarTrailing) {
            Button(action: {
                isPresented = false
            }) {
                Image(systemName: "xmark.circle.fill")
                    .font(.title3)
                    .fontWeight(.medium)
                    .foregroundStyle(Color.primary, .secondary, .thinMaterial)
            }
        }
    }
    
    var altDescription: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("For creators, by creator.")
                
            HStack {
                Text("Made with love in")
                
                HStack(spacing: -4) {
                    Image("poland")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 24, height: 24)
                    
                    Image("turkey")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 24, height: 24)
                }
            }
            .font(.title)
            
            Text("Lodz, Istanbul")
                .font(.title)
                
            HStack {
                Image(systemName: "heart.fill")
                    .font(.footnote)
                    
                Text("Built on trust. Self-funded and devoted to privacy.")
                    .font(.footnote)
            }
            .foregroundStyle(Color.purple)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 16)
        .padding(.bottom, 16)
    }
    
    func buttons(proxy: ScrollViewProxy) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            Button(action: {
                withAnimation(.spring) {
                    proxy.scrollTo(scrollId, anchor: .top)
                }
            }) {
                HStack {
                    Image(systemName: "arrow.up")
                    Text("Back to plans")
                }
            }
            
            Button(action: {
                
            }) {
                HStack {
                    Image(systemName: "arrow.clockwise")
                    Text("Restore purchases")
                }
            }
            .tint(.secondary)
            
            Link(destination: Constants.privacyPolicyURL) {
                HStack {
                    Image(systemName: "shield.lefthalf.filled")
                    Text("Privacy Policy")
                }
                   
            }
            .tint(.secondary)
            
            Link(destination: Constants.termsOfUseURL) {
                HStack {
                    Image(systemName: "text.document")
                    Text("Terms of Service")
                }
            }
            .tint(.secondary)

        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 16)
        .font(.headline)
        .fontWeight(.medium)
    }
}

// MARK: - SUB VIEWS
extension PaywallView {
    private func restartTimer() {
        timer.upstream.connect().cancel()
        timer = Timer.publish(every: 5, on: .main, in: .common).autoconnect()
    }
}

#Preview {
    NavigationStack {
        PaywallView(isPresented: .constant(true))
    }
    .environmentObject(PaywallViewModel())
}
