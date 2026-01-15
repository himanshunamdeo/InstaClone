//
//  FeedView.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 25/12/25.
//

import SwiftUI

struct FeedView: View {
    
    @StateObject var feedsViewModel = FeedViewModel()
    
    var body: some View {
        NavigationStack {
            
            ZStack {
             
                ScrollView {
                    Divider()
                    LazyVStack(spacing: 30) {
                        ForEach(feedsViewModel.posts) { post in
                            FeedCell(post: post)
                            Divider()
                        }
                    }
                    .padding(.top)
                }
                .navigationTitle("Feeds")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Image("instagram_logo")
                            .resizable()
                            .frame(width: 100, height: 32)
                    }
                    
                    ToolbarItem(placement: .topBarTrailing) {
                        Image(systemName: "paperplane")
                            .imageScale(.large)
                    }
                }

                if feedsViewModel.isLoading {
                    loadingView
                }
            }
        }
    }
}

#Preview {
    FeedView()
}
