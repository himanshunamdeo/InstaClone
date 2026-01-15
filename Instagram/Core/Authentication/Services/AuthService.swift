//
//  AuthService.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 06/01/26.
//

import Foundation
import FirebaseAuth
import Combine
import FirebaseFirestore

protocol AuthServiceProtocol {
    func login(email: String, password: String) async throws
    func createUser(email: String, password: String, username: String) async throws
    func loadUserData() async throws
    func signout()
}

class AuthService: AuthServiceProtocol {
    
    @Published var userSession: FirebaseAuth.User?
    @Published var currentUser: User?
    
    static let shared = AuthService()
    
    private init() {
        Task { try await loadUserData() }
    }
    
    func login(email: String, password: String) async throws {
        do {
            let result = try await Auth.auth().signIn(withEmail: email, password: password)
            self.userSession = result.user
            try await loadUserData()
        } catch let error {
            print(error)
        }
    }
    
    func createUser(email: String, password: String, username: String) async throws {
        do {
            let result = try await Auth.auth().createUser(withEmail: email, password: password)
            self.userSession = result.user
            uploadUserData(uid: result.user.uid, username: username, email: email)
            
        } catch let error {
            print(error)
        }
    }
    
    func loadUserData() async throws {
        userSession = Auth.auth().currentUser
        guard let currentUserId = userSession?.uid else { return }
        self.currentUser = try await UserService().fetchUser(uid: currentUserId)
    }
    
    func signout() {
        try? Auth.auth().signOut()
        self.userSession = nil
    }
    
    private func uploadUserData(uid: String, username: String, email: String) {
        let user = User(id: uid, userName: username, email: email)
        self.currentUser = user
        do {
            let encodedUser = try Firestore.Encoder().encode(user)
            Firestore.firestore().collection("users").document(user.id).setData(encodedUser)
        } catch {
            print("Error uploding user \(error.localizedDescription)")
        }
        
    }
}
