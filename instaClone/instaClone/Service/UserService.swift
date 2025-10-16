//
//  UserService.swift
//  instaClone
//
//  Created by ALİ DEVECİ on 10.02.2025.
//

import Foundation
import Firebase

struct UserService{
    
    @MainActor
     static func fetchAllUsers() async throws -> [User] {
        let snapShot = try await Firestore.firestore().collection("users").getDocuments()
         return snapShot.documents.compactMap({try? $0.data(as: User.self)})
    }
}
