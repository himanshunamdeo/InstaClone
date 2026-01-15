//
//  Post.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 05/01/26.
//

import Foundation
import Firebase

struct Post: Identifiable, Hashable, Codable {
    let id: String
    let ownerId: String
    let caption: String
    var likes: Int
    let imageURL: String
    let timestamp: Timestamp
    var user: User?
}

extension Post {
    static var MOCK_POSTS: [Post] = [
        .init(id: UUID().uuidString, ownerId: UUID().uuidString, caption: "I am stronger than I think and braver than I feel", likes: 233, imageURL: "alucard-guns-5120x2880-22588", timestamp: Timestamp(), user: User.MOCK_USERS[0]),
        .init(id: UUID().uuidString, ownerId: UUID().uuidString, caption: "My power comes from within and grows every day", likes: 432, imageURL: "chainsaw-man-the-11520x6480-23984", timestamp: Timestamp(), user: User.MOCK_USERS[1]),
        .init(id: UUID().uuidString, ownerId: UUID().uuidString, caption: "The only validation I need is my own", likes: 454, imageURL: "fate-rewinder-5120x2880-23947", timestamp: Timestamp(), user: User.MOCK_USERS[2]),
        .init(id: UUID().uuidString, ownerId: UUID().uuidString, caption: "I have everything I need to rise and thrive", likes: 233, imageURL: "itachi-uchiha-pose-3840x2160-20822", timestamp: Timestamp(), user: User.MOCK_USERS[3]),
        .init(id: UUID().uuidString, ownerId: UUID().uuidString, caption: "Confidence looks good on me, and I wear it daily", likes: 234, imageURL: "monkey-d-luffy-red-5120x2880-24473", timestamp: Timestamp(), user: User.MOCK_USERS[4]),
        .init(id: UUID().uuidString, ownerId: UUID().uuidString, caption: "I am the author of my own story, and this is my favorite chapter", likes: 563, imageURL: "roronoa-zoro-neon-5120x2880-19829", timestamp: Timestamp(), user: User.MOCK_USERS[5])
    ]
}
