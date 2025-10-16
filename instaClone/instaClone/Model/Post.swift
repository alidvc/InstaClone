//
//  Post.swift
//  instaClone
//
//  Created by ALİ DEVECİ on 25.01.2025.
//

import Foundation

struct Post: Identifiable, Hashable, Codable {
    let id: String
    let ownerUid: String
    let caption: String
    var likes: Int
    let imageUrl: String
    let timestamp: Date
    var user: User?
}

extension Post {
    static var MOCK_POST: [Post] = [
        .init(id: UUID().uuidString, ownerUid: UUID().uuidString, caption: "Lorem Ipsum is simply dummy text of the printing and typesetting industry.", likes: 123, imageUrl: "monkey1", timestamp: Date(), user: User.MOCK_USER[0]),
        .init(id: UUID().uuidString, ownerUid: UUID().uuidString, caption: "Lorem Ipsum is simply dummy text of the printing and typesetting industry.", likes: 234, imageUrl: "monkey2", timestamp: Date(), user: User.MOCK_USER[1]),
        .init(id: UUID().uuidString, ownerUid: UUID().uuidString, caption: "Lorem Ipsum is simply dummy text of the printing and typesetting industry.", likes: 176, imageUrl: "monkey3", timestamp: Date(), user: User.MOCK_USER[2]),
        .init(id: UUID().uuidString, ownerUid: UUID().uuidString, caption: "Lorem Ipsum is simply dummy text of the printing and typesetting industry.", likes: 152, imageUrl: "monkey4", timestamp: Date(), user: User.MOCK_USER[3]),
        .init(id: UUID().uuidString, ownerUid: UUID().uuidString, caption: "Lorem Ipsum is simply dummy text of the printing and typesetting industry.", likes: 142, imageUrl: "monkey5", timestamp: Date(), user: User.MOCK_USER[4])
    ]
}
