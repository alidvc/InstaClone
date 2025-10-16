//
//  ImageUploader.swift
//  instaClone
//
//  Created by ALİ DEVECİ on 12.02.2025.
//

import Foundation
import Firebase
import FirebaseStorage
import SwiftUI

struct ImageUploader{
    static func uploadImage(image: UIImage) async throws -> String?{
        guard let imageData = image.jpegData(compressionQuality: 0.75) else { return nil}
        
        let fileName = NSUUID().uuidString
        let ref = Storage.storage().reference(withPath: "/profile_image/\(fileName)")
        
        do{
            let _ = try await ref.putDataAsync(imageData)
            let url = try await ref.downloadURL()
            return url.absoluteString
        }catch{
            print("Dosya yüklenirken hata oluştu: \(error.localizedDescription)")
            return nil
        }
    }
}
