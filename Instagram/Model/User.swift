//
//  User.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 05/01/26.
//

import Foundation
import FirebaseAuth

struct User: Identifiable, Codable, Hashable {
    let id: String
    var userName: String
    var profileImageURL: String?
    var fullname: String?
    var bio: String?
    var email: String
    
    var isCurrentUser: Bool {
        guard let currentID = Auth.auth().currentUser?.uid else { return false }
        return currentID == id
    }
}

extension User  {
    static var MOCK_USERS: [User] = [
        .init(id: UUID().uuidString, userName: "giyu", profileImageURL: "giyu-tomioka-5120x2880-23653", fullname: "Giyu Tomioka", bio: "Fairly tall young man of a lean muscular stature and pale complexion, who is almost always seen wearing a stoic expression.", email: "tomioka.giyu@yopmail.com"),
        .init(id: UUID().uuidString, userName: "mitsuri", profileImageURL: "mitsuri-kanroji-3840x2160-22627", fullname: "Mitsuri Kanroji", bio: "Curvaceous young woman of pale skin complexion, whose slender, graceful build belies her deceptive muscular strength.", email: "mitsuri.kanroji@yopmail.com"),
        .init(id: UUID().uuidString, userName: "muichiro", profileImageURL: "muichiro-tokito-5120x2880-22499", fullname: "Muichiro Tokito", bio: "air-headed individual who seems to constantly wander off in thought and is unable to focus on anything. Extremely impassive - and at times obtuse.", email: "tokito.muichiro@yopmail.com"),
        .init(id: UUID().uuidString, userName: "tengen", profileImageURL: "tengen-uzui-5120x2880-23651", fullname: "Tengen Uzui", bio: "Very tall, broad-shouldered, and incredibly muscular man with lightly-tanned skin and white hair. His hair is of an uneven length, the longest strands reaching his shoulders", email: "tengen.uzui@yopmail.com"),
        .init(id: UUID().uuidString, userName: "Goku", profileImageURL: "goku-ultra-instinct-5120x2880-21414", fullname: "Son Goku", bio: "Eccentric, monkey-tailed boy who practices martial arts and possesses superhuman strength.", email: "son.goku@yopmail.com"),
        .init(id: UUID().uuidString, userName: "zenitsu", profileImageURL: "zenitsu-agatsuma", fullname: "Zenitsu Agatsuma", bio: "Cowardly, pessimistic, weak-willed, insecure and anxious, often claiming that he doesn't have long to live due to the dangerous job of being a Demon Slayer.", email: "zenitsu.agatsuma@yopmail.com")
    ]
}
