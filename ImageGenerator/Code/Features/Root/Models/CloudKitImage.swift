//
//  CloudKitImage.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 27.03.2025.
//

import Foundation
import CloudKit

struct CloudKitImage: Hashable {
    let imageURL: URL?
    let createdAt: Date?
    let prompt: String?
    let selectPrompt: String?
    let searchPrompt: String?
    let style: String?
    let generatorType: String?
    let record: CKRecord
    
    static let dummy = CloudKitImage(imageURL: URL(string: "https://placehold.co/600x400")!, createdAt: Date(), prompt: "Test", selectPrompt: "nul", searchPrompt: nil, style: "deneme", generatorType: "prompt", record: CKRecord(recordType: "Image"))
}
