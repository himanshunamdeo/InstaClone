//
//  ImageUploaderService.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 12/01/26.
//

import Foundation
import FirebaseStorage
import Combine
import UIKit


struct ImageUploaderService {
    static func uploadImage(image: UIImage) async throws -> String? {
        guard let imageData = image.jpegData(compressionQuality: 05) else { return nil }
        let filename = UUID().uuidString
        let ref = Storage.storage().reference(withPath: "/profile_images/\(filename)")
        
        do {
            let _ = try await ref.putDataAsync(imageData)
            let url = try await ref.downloadURL()
            return url.absoluteString
        } catch {
            print("Failed to upload image with error \(error.localizedDescription)")
            return nil
        }
    }
}
