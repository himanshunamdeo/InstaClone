//
//  FeedViewModel.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 15/01/26.
//

import Foundation
import Combine
import FirebaseFirestore

class FeedViewModel: ObservableObject {
    
    @Published var posts = [Post]()
    @Published var isLoading = true
    
    init() {
        Task {
            try await fetchPosts()
            isLoading = false
        }
    }
    
    func fetchPosts() async throws {
        self.posts = try await PostService.fetchFeedPosts()
    }
}
