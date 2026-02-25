//
//  MyOtherAppsView.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 16.01.2025.
//


import SwiftUI

struct MyOtherAppsView: View {
    
    let bdaybuddyURL = URL(string: "https://apps.apple.com/tr/app/bdaybuddy/id6476773266?l")
    let qrWizardURL = URL(string: "https://apps.apple.com/tr/app/qr-wizard-qr-generator/id6480342083?l=")
    
    var body: some View {
        List {
            Section("See my other apps") {
                bdaybuddyLayer
                qrWizardLayer
            }
        }
    }
    
    var bdaybuddyLayer: some View {
        HStack {
            Image("bdaybuddy")
                .resizable()
                .scaledToFit()
                .frame(width: 50, height: 50)
                .clipShape(RoundedRectangle(cornerRadius: 10))
            
            VStack(alignment: .leading) {
                Text("BdayBuddy")
                    .font(.headline)
                    
                Text("Birthday Reminder App")
                    .font(.subheadline)
                    
            }
            
            Spacer()
            
            Button {
                guard let url = bdaybuddyURL else { return }
                UIApplication.shared.open(url)
            } label: {
                Image(systemName: "chevron.right")
            }
        }
    }
    
    var qrWizardLayer: some View {
        HStack {
            Image("qrwizard")
                .resizable()
                .scaledToFit()
                .frame(width: 50, height: 50)
                .clipShape(RoundedRectangle(cornerRadius: 10))
            
            VStack(alignment: .leading) {
                Text("QR Wizard")
                    .font(.headline)
                    
                Text("QR Code Generator App")
                    .font(.subheadline)
                    
            }
            
            Spacer()
            
            Button {
                guard let url = qrWizardURL else { return }
                UIApplication.shared.open(url)
            } label: {
                Image(systemName: "chevron.right")
            }
        }
    }
}

#Preview {
    MyOtherAppsView()
}
