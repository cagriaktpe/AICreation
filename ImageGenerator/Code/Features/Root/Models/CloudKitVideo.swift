//
//  CloudKitVideo.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 4.05.2025.
//

import Foundation
import CloudKit

struct CloudKitVideo: Hashable {
    let videoURL: URL?
    let createdAt: Date?
    let generatorType: String?
    let record: CKRecord
    
    static let dummy = CloudKitVideo(
        videoURL: nil,
        createdAt: Date(),
        generatorType: "Video",
        record: CKRecord(recordType: "Video")
    )
}
