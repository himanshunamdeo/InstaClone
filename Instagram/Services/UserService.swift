//
//  UserService.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 09/01/26.
//

import Foundation
import FirebaseFirestore

protocol UserServiceProtocol {
    func fetchAllUsers() async throws -> [User]
}

class UserService: UserServiceProtocol {
    
    func fetchAllUsers() async throws -> [User] {
        var users = [User]()
        do {
            let snapshot = try await Firestore.firestore().collection("users").getDocuments()
            let documents = snapshot.documents
            
            users = documents.compactMap { try? $0.data(as: User.self )}
            
        } catch {
            print(error)
        }
        
        return users
    }
    
    func fetchUser(uid: String) async throws -> User {
        let snapshot = try await Firestore.firestore().collection("users").document(uid).getDocument()
        return try snapshot.data(as: User.self)
    }
}
