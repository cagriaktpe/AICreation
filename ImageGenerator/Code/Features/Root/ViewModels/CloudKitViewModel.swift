//
//  CloudKitViewModel.swift
//  ImageGenerator
//
//  Created by Samet Çağrı Aktepe on 27.09.2024.
//

import SwiftUI
import CloudKit

enum CloudKitRecordType: String {
    case userProfiles = "UserProfiles"
    case images = "Images"
    case videos = "Videos"
}

enum CloudKitDatabase: String {
    case publicDatabase = "Public"
    case privateDatabase = "Private"
}

class CloudKitViewModel: ObservableObject {
        
    @Published private(set) var userRecordID: CKRecord.ID? = nil {
        didSet {
            getImages()
            getVideos()
        }
    }
    
    @Published private(set) var userProfile: UserProfile? = nil
        
    @MainActor
    @Published private(set) var images: [CloudKitImage] = []
    
    @MainActor
    @Published private(set) var videos: [CloudKitVideo] = []
    
    @Published var isImagesLoading: Bool = false
    @Published var isVideosLoading: Bool = false
    
    let identifier = "iCloud.com.sametcagriaktepe.AICreation"
    
    init() {
        getiCloudStatus()
        getStabilityAICertificate()
    }
    
    private func getiCloudStatus() {
        CKContainer(identifier: identifier).accountStatus { [weak self] returnedStatus, returnedError in
            DispatchQueue.main.async {
                switch returnedStatus {
                case .available:
                    print("iCloud Available")
                    self?.fetchiCloudUserRecordID()
                case .couldNotDetermine:
                    print("iCloud Could Not Determine")
                case .noAccount:
                    print("iCloud No Account")
                case .restricted:
                    print("iCloud Restricted")
                default:
                    print("iCloud Default")
                }
            }
        }
    }
    
    func fetchiCloudUserRecordID() {
        CKContainer(identifier: identifier).fetchUserRecordID { [weak self] returnedID, returnedError in
            if let id = returnedID {
                DispatchQueue.main.async {
                    self?.userRecordID = id
                    print("User Record ID: \(self?.userRecordID?.recordName ?? "")")
                    self?.fetchUserProfile()
                }
            } else {
                print("Error: \(returnedError?.localizedDescription ?? "")")
            }
        }
    }
    
    private func saveItem(record: CKRecord, database: CloudKitDatabase = .publicDatabase) {
        let container = CKContainer(identifier: identifier)
        
        let targetDatabase: CKDatabase
        
        switch database {
        case .privateDatabase:
            targetDatabase = container.privateCloudDatabase
        case .publicDatabase:
            targetDatabase = container.publicCloudDatabase
        }
        
        targetDatabase.save(record) { [weak self] returnedRecord, returnedError in
            print("Record: \(String(describing: returnedRecord))")
            print("Error: \(String(describing: returnedError))")

            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                self?.fetchUserProfile()
            }
        }
    }
    
    func addOperation(operation: CKDatabaseOperation, database: CloudKitDatabase = .publicDatabase) {
        let container = CKContainer(identifier: identifier)
        let targetDatabase: CKDatabase

        switch database {
        case .privateDatabase:
            targetDatabase = container.privateCloudDatabase
        case .publicDatabase:
            targetDatabase = container.publicCloudDatabase
        }

        targetDatabase.add(operation)
    }

    
    func fetchMedia() async {
        getImages()
        getVideos()
        
        while isImagesLoading || isVideosLoading {
            try? await Task.sleep(nanoseconds: 1_000_000_000)
        }
    }
}

// MARK: - FOR USER PROFILE
extension CloudKitViewModel {
    
    private func fetchUserProfile() {
        guard let userRecordID = userRecordID else { return }
        
        let predicate = NSPredicate(format: "userRecordName == %@", userRecordID.recordName)
        
        let query = CKQuery(recordType: CloudKitRecordType.userProfiles.rawValue, predicate: predicate)
        let queryOperation = CKQueryOperation(query: query)
        
        var userProfile: UserProfile? = nil
        
        queryOperation.recordMatchedBlock = { _, returnedResult in
            switch returnedResult {
            case .success(let record):
                print("Record: \(record)")
                guard let userRecordName = record["userRecordName"] as? String else { return }
                guard let credits = record["credits"] as? Int else { return }
                userProfile = UserProfile(userRecordName: userRecordName, credits: credits, record: record)
                print("User Profile Found: \(userProfile?.userRecordName ?? "") - \(userProfile?.credits ?? 0)")
            case .failure(let error):
                print("Error: \(error)")
            }
        }
        
        queryOperation.queryResultBlock = { returnedResult in
            switch returnedResult {
            case .success:
                print("Query Success")
                DispatchQueue.main.async {
                    self.userProfile = userProfile
                }
                
                if userProfile == nil {
                    self.createUserProfile()
                }
                
            case .failure(let error):
                print("Error: \(error)")
            }
        }
        
        addOperation(operation: queryOperation)
    }
    
    private func createUserProfile() {
        guard let userRecordID = userRecordID else { return }
        
        let record = CKRecord(recordType: CloudKitRecordType.userProfiles.rawValue)
        record["userRecordName"] = userRecordID.recordName
        record["credits"] = 5
        
        saveItem(record: record)
    }
    
}

// MARK: - FOR CREDIT
extension CloudKitViewModel {
    func useCredit(amount: Int) {
        
        guard let userProfile = userProfile else { return }
        
        let record = userProfile.record
        record["credits"] = userProfile.credits - amount
        saveItem(record: record)
    }
    
    func addCredit(amount: Int) {
        guard let userProfile = userProfile else { return }
        
        let record = userProfile.record
        record["credits"] = userProfile.credits + amount
        saveItem(record: record)
    }
    
    func hasEnoughCredits(amount: Int) -> Bool {
        guard let userProfile = userProfile else { return false }
        
        return userProfile.credits >= amount
    }
}

// MARK: - FOR IMAGE
extension CloudKitViewModel {
    func addImage(image: UIImage, prompt: String? = nil, selectPrompt: String? = nil, searchPrompt: String? = nil, style: String? = nil, generatorType: String?, database: CloudKitDatabase) {
        guard let userRecordID = userRecordID else { return }
        
        let record = CKRecord(recordType: CloudKitRecordType.images.rawValue)
        record["userRecordName"] = userRecordID.recordName
        record["prompt"] = prompt
        record["selectPrompt"] = selectPrompt
        record["searchPrompt"] = searchPrompt
        record["style"] = style
        record["generatorType"] = generatorType
        
        let imageData = image.jpegData(compressionQuality: 1)
        let imageAsset = CKAsset(fileURL: URL(fileURLWithPath: NSTemporaryDirectory() + UUID().uuidString))
        do {
            guard let url = imageAsset.fileURL else { return }
            try imageData?.write(to: url)
            record["image"] = imageAsset
        } catch {
            print("Error: \(error)")
        }
        
        saveItem(record: record, database: database)
    }
    
    func getImages() {
        if userRecordID == nil {
            print("User Record ID is nil")
            return
        }
        
        let predicate = NSPredicate(value: true)

        let query = CKQuery(recordType: CloudKitRecordType.images.rawValue, predicate: predicate)
        query.sortDescriptors = [NSSortDescriptor(key: "creationDate", ascending: false)]
        let queryOperation = CKQueryOperation(query: query)
        
        DispatchQueue.main.async {
            self.isImagesLoading = true
        }
                
        queryOperation.recordMatchedBlock = { _, returnedResult in
            switch returnedResult {
            case .success(let record):
                print("Record: \(record)")
                let imageAsset = record["image"] as? CKAsset
                let prompt = record["prompt"] as? String
                let selectPrompt = record["selectPrompt"] as? String
                let searchPrompt = record["searchPrompt"] as? String
                let style = record["style"] as? String
                let generatorType = record["generatorType"] as? String
                DispatchQueue.main.async {
                    if self.images.contains(where: { $0.record.recordID == record.recordID }) {
                        return
                    }
                    
                    self.images.append(CloudKitImage(imageURL: imageAsset?.fileURL, createdAt: record.creationDate, prompt: prompt, selectPrompt: selectPrompt, searchPrompt: searchPrompt, style: style, generatorType: generatorType, record: record))
                }
            case .failure(let error):
                print("Error: \(error)")
            }
        }
        
        queryOperation.queryResultBlock = { returnedResult in
            DispatchQueue.main.async {
                self.isImagesLoading = false
            }
            switch returnedResult {
            case .success:
                print("Query Success")
                DispatchQueue.main.async {
                    print("Images: \(self.images.count)")
                }
                
            case .failure(let error):
                print("Error: \(error)")
            }
        }
        
        addOperation(operation: queryOperation, database: .publicDatabase)
    }
    
    func deleteImage(image: CloudKitImage, database: CloudKitDatabase = .publicDatabase) {
        let container = CKContainer(identifier: identifier)
        let targetDatabase: CKDatabase
        
        switch database {
        case .privateDatabase:
            targetDatabase = container.privateCloudDatabase
        case .publicDatabase:
            targetDatabase = container.publicCloudDatabase
        }

        targetDatabase.delete(withRecordID: image.record.recordID) { [weak self] returnedRecordID, returnedError in
            print("Record ID: \(String(describing: returnedRecordID))")
            print("Error: \(String(describing: returnedError))")

            DispatchQueue.main.async {
                self?.images.removeAll { $0 == image }
            }
        }
    }
}

// MARK: - FOR VIDEO
extension CloudKitViewModel {
    func addVideo(videoPath: String, generatorType: String?, database: CloudKitDatabase) {
        guard let userRecordID = userRecordID else { return }
        
        let record = CKRecord(recordType: CloudKitRecordType.videos.rawValue)
        record["userRecordName"] = userRecordID.recordName
        record["generatorType"] = generatorType
        
        let videoURL = URL(string: videoPath)
        if let videoURL = videoURL {
            record["video"] = CKAsset(fileURL: videoURL)
        } else {
            print("Invalid video URL")
            return
        }
        
        saveItem(record: record, database: database)
    }
    
    func getVideos() {
        if userRecordID == nil {
            print("User Record ID is nil")
            return
        }
        
        let predicate = NSPredicate(value: true)

        let query = CKQuery(recordType: CloudKitRecordType.videos.rawValue, predicate: predicate)
        query.sortDescriptors = [NSSortDescriptor(key: "creationDate", ascending: false)]
        let queryOperation = CKQueryOperation(query: query)
        
        DispatchQueue.main.async {
            self.isVideosLoading = true
        }
                
        queryOperation.recordMatchedBlock = { _, returnedResult in
            switch returnedResult {
            case .success(let record):
                print("Record: \(record)")
                let videoAsset = record["video"] as? CKAsset
                let generatorType = record["generatorType"] as? String
                DispatchQueue.main.async {
                    if self.videos.contains(where: { $0.record.recordID == record.recordID }) {
                        return
                    }
                    
                    self.videos.append(CloudKitVideo(videoURL: videoAsset?.fileURL, createdAt: record.creationDate, generatorType: generatorType, record: record))
                }
            case .failure(let error):
                print("Error: \(error)")
            }
        }
        
        queryOperation.queryResultBlock = { returnedResult in
            DispatchQueue.main.async {
                self.isVideosLoading = false
            }
            
            switch returnedResult {
            case .success:
                print("Query Success")
                DispatchQueue.main.async {
                    print("Videos: \(self.videos.count)")
                }
                
            case .failure(let error):
                print("Error: \(error)")
            }
        }
        
        addOperation(operation: queryOperation, database: .privateDatabase)
    }
    
    func deleteVideo(video: CloudKitVideo, database: CloudKitDatabase) {
        let container = CKContainer(identifier: identifier)
        let targetDatabase: CKDatabase
        
        switch database {
        case .privateDatabase:
            targetDatabase = container.privateCloudDatabase
        case .publicDatabase:
            targetDatabase = container.publicCloudDatabase
        }
        
        targetDatabase.delete(withRecordID: video.record.recordID) { [weak self] returnedRecordID, returnedError in
            print("Record ID: \(String(describing: returnedRecordID))")
            print("Error: \(String(describing: returnedError))")
            
            DispatchQueue.main.async {
                self?.videos.removeAll { $0 == video }
            }
        }
    }
        
}


// MARK: - FOR FILES
extension CloudKitViewModel {
    func getStabilityAICertificate() {
        let predicate = NSPredicate(value: true)

        let query = CKQuery(recordType: "Certificates", predicate: predicate)
        
        let queryOperation = CKQueryOperation(query: query)
        
        queryOperation.recordMatchedBlock = { _, returnedResult in
            switch returnedResult {
            case .success(let record):
                print("Record: \(record)")
                let fileAsset = record["file"] as? CKAsset
                let fileName = record["fileName"] as? String
                
                guard let fileURL = fileAsset?.fileURL else { return }
                guard let certificateData = try? Data(contentsOf: fileURL) else { return }
                
                print("Certificate Data: \(certificateData)")
                
                if fileName == "Stability" {
                    let saveURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0].appendingPathComponent("api.stability.ai")
                            try? certificateData.write(to: saveURL)
                    
                    self.loadStabilityCertificateToAllServices()
                    
                    print("Stability Certificate Loaded")
                }
                
                if fileName == "Lab" {
                    let saveURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0].appendingPathComponent("api.lab.ai")
                            try? certificateData.write(to: saveURL)
                    
                    self.loadLabCertificateToAllServices()
                    
                    print("Lab Certificate Loaded")
                }
                
            case .failure(let error):
                print("Error: \(error)")
            }
        }
        
        queryOperation.queryResultBlock = { returnedResult in
            switch returnedResult {
            case .success:
                print("Query Success")
            case .failure(let error):
                print("Error: \(error)")
            }
        }
        
        addOperation(operation: queryOperation)
    }
    
    func loadStabilityCertificateToAllServices() {
        ControlService.shared.loadCertificate()
        EditService.shared.loadCertificate()
        GenerateService.shared.loadCertificate()
        ResultsService.shared.loadCertificate()
        UpscaleService.shared.loadCertificate()
    }
    
    func loadLabCertificateToAllServices() {
        LabImageEffectsService.shared.loadCertificate()
        LabPortraitEditingService.shared.loadCertificate()
        LabAsyncResultService.shared.loadCertificate()
        FaceSwapService.shared.loadCertificate()
        ImageToVideoService.shared.loadCertificate()
    }
}

