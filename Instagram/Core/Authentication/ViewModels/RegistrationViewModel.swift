//
//  RegistrationViewModel.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 07/01/26.
//

import Foundation
import Combine

class RegistrationViewModel: ObservableObject {
    
    @Published var username = ""
    @Published var email = ""
    @Published var password = ""
    
    func createUser() async throws {
        try await AuthService.shared.createUser(email: email, password: password, username: username)
        
        username = ""
        email = ""
        password = ""
    }
}
