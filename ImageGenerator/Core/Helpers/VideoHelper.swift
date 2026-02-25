//
//  VideoHelper.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 4.05.2025.
//

import Foundation
import AVFoundation

class VideoHelper {
    static let shared = VideoHelper()
    
    private init() {}
    
    func downloadVideo(from url: URL, name: String, completion: @escaping (URL?) -> Void) {
        
        // if video already exists, return it
        let tempDirectory = FileManager.default.temporaryDirectory
        let destinationURL = tempDirectory.appendingPathComponent(name).appendingPathExtension("mov")
        if FileManager.default.fileExists(atPath: destinationURL.path) {
            completion(destinationURL)
            return
        }
        
        let task = URLSession.shared.downloadTask(with: url) { localURL, response, error in
            guard let localURL = localURL, error == nil else {
                completion(nil)
                return
            }
            
            let tempDirectory = FileManager.default.temporaryDirectory
            let destinationURL = tempDirectory.appendingPathComponent(name).appendingPathExtension("mov")
            
            do {
                try FileManager.default.moveItem(at: localURL, to: destinationURL)
                print("File moved to: \(destinationURL)")
                completion(destinationURL)
            } catch {
                print("Error moving file: \(error)")
                completion(nil)
            }
        }
        
        task.resume()
    }
    
    func getVideoAspectRatio(from url: URL) -> CGFloat? {
        let asset = AVAsset(url: url)
        guard let track = asset.tracks(withMediaType: .video).first else { return nil }
        let size = track.naturalSize
        return size.width / size.height
    }
    
    func saveVideoData(data: Data, name: String) -> URL? {
        let tempDirectory = FileManager.default.temporaryDirectory
        let destinationURL = tempDirectory.appendingPathComponent(name).appendingPathExtension("mov")
        
        do {
            try data.write(to: destinationURL)
            return destinationURL
        } catch {
            print("Error saving video data: \(error)")
            return nil
        }
    }
}
