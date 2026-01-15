//
//  PostGridViewModel.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 15/01/26.
//

import Combine

class PostGridViewModel: ObservableObject {
    
    @Published var posts = [Post]()
    private let user: User
    
    init(user: User) {
        self.user = user
        
        Task {
            try await fetchPosts()
        }
    }
    
    func fetchPosts() async throws {
        self.posts = try await PostService.fetchUserPosts(uid: user.id)
        
        for i in 0..<posts.count {
            posts[i].user = user
        }
    }
}
