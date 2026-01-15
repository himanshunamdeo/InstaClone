//
//  SearchViewModel.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 09/01/26.
//

import Foundation
import Combine

class SearchViewModel: ObservableObject {
    @Published var users = [User]()
    let userService = UserService()
    init() {
        Task{ try await fetchAllUsers() }
    }
    
    func fetchAllUsers() async throws {
        do {
            users = try await userService.fetchAllUsers()
        } catch {
            print(error)
        }
        
    }
    
}
