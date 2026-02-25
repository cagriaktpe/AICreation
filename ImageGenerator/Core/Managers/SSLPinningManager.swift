//
//  SSLPinningManager.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 5.04.2025.
//

import Foundation
import Security

class SSLPinningManager: NSObject, URLSessionDelegate {
    var pinnedCertificates: [Data]?

    init(certificateFilename: String) {
        super.init()
        self.pinnedCertificates = loadCertificate(filename: certificateFilename)
    }
    
    private func loadCertificate(filename: String) -> [Data]? {
        guard let path = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first?.appendingPathComponent(filename).path else {
            return nil
        }
        
        if let certificateData = try? Data(contentsOf: URL(fileURLWithPath: path)) {
            return [certificateData]
        }
        
        return nil
    }

    func urlSession(_ session: URLSession, didReceive challenge: URLAuthenticationChallenge, completionHandler: @escaping (URLSession.AuthChallengeDisposition, URLCredential?) -> Void) {
        guard let serverTrust = challenge.protectionSpace.serverTrust else {
            completionHandler(.cancelAuthenticationChallenge, nil)
            return
        }

        var error: CFError?
        let status = SecTrustEvaluateWithError(serverTrust, &error)
        if status, error == nil {
            if let certificates = SecTrustCopyCertificateChain(serverTrust) as? [SecCertificate] {
                let serverCertificatesDataList = certificates.map { SecCertificateCopyData($0) as Data }
                for serverCertificateData in serverCertificatesDataList {
                    if let pinnedCertificate = self.pinnedCertificates, pinnedCertificate.contains(serverCertificateData) {
                        print("Sertifika doğrulandı, bağlantı güvenli.")
                        let credential = URLCredential(trust: serverTrust)
                        completionHandler(.useCredential, credential)
                        return
                    }
                }
            }
        }

        print("Sertifika doğrulanamadı, bağlantı reddedildi.")
        completionHandler(.cancelAuthenticationChallenge, nil)
    }
}
