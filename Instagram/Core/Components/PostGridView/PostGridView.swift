//
//  PostGridView.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 05/01/26.
//

import SwiftUI
import Kingfisher

struct PostGridView: View {
    
    let gridItems: [GridItem] = [.init(.flexible(), spacing: 1),
                                 .init(.flexible(), spacing: 1),
                                 .init(.flexible(), spacing: 1)]
    
    @StateObject var postViewModel: PostGridViewModel
    
    init(user: User) {
        _postViewModel = StateObject(wrappedValue: PostGridViewModel(user: user))
    }
    
    var imageDimension = UIScreen.main.bounds.width / 3 - 1
    
    var body: some View {
        LazyVGrid(columns: gridItems, spacing: 1) {
            ForEach(postViewModel.posts) { post in
                KFImage(URL(string: post.imageURL))
                    .resizable()
                    .scaledToFill()
                    .frame(width: imageDimension, height: imageDimension)
                    .clipped()
            }
        }
    }
}

#Preview {
    PostGridView(user: User.MOCK_USERS[0])
}
