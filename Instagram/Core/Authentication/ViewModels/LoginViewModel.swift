//
//  LoginViewModel.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 07/01/26.
//

import Foundation
import Combine

class LoginViewModel: ObservableObject {
    
    @Published var email = ""
    @Published var password = ""
    
    func signIn() async throws {
        try await AuthService.shared.login(email: email, password: password)
    }
}
