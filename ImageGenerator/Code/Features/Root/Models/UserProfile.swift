//
//  UserProfile.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 26.03.2025.
//

import Foundation
import CloudKit

struct UserProfile: Hashable {
    let userRecordName: String
    let credits: Int
    let record: CKRecord
}
