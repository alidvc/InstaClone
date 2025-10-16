//
//  User.swift
//  instaClone
//
//  Created by ALİ DEVECİ on 25.01.2025.
//

import Foundation
import Firebase
import FirebaseAuth

struct User: Identifiable,Hashable, Codable{
    let id: String
    var username: String
    var profileImageURL: String?
    var fullName: String?
    var bio: String?
    let email: String
    
    var isCurrentUser: Bool{
        guard let currentUid = Auth.auth().currentUser?.uid else{ return false }
        return currentUid == id
        
    }
}
 extension User{
     
     static var MOCK_USER: [User] = [
        .init(id: UUID().uuidString, username: "monkey1", profileImageURL: "monkey1", fullName: "Monkey 1", bio: "Lorem Ipsum is simply dummy text of the printing and typesetting industry.", email: "monkey1@gmail.com"),
        .init(id: UUID().uuidString, username: "monkey2", profileImageURL: "monkey2", fullName: "Monkey 2", bio: "Lorem Ipsum is simply dummy text of the printing and typesetting industry.", email: "monkey2@gmail.com"),
        .init(id: UUID().uuidString, username: "monkey3", profileImageURL: "monkey3", fullName: "Monkey 3", bio: "Lorem Ipsum is simply dummy text of the printing and typesetting industry.", email: "monkey3@gmail.com"),
        .init(id: UUID().uuidString, username: "monkey4", profileImageURL: "monkey4", fullName: "Monkey 4", bio: "Lorem Ipsum is simply dummy text of the printing and typesetting industry.", email: "monkey4@gmail.com"),
        .init(id: UUID().uuidString, username: "monkey5", profileImageURL: "monkey5", fullName: "Monkey 5", bio: "Lorem Ipsum is simply dummy text of the printing and typesetting industry.", email: "monkey5@gmail.com")
    ]
}


