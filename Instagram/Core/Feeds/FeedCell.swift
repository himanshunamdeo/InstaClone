//
//  FeedCell.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 25/12/25.
//

import SwiftUI
import Kingfisher

struct FeedCell: View {
    
    let post: Post
    
    private var name: String {
        return post.user?.userName ?? "Anonymous"
    }
    private var caption: String {
        post.caption
    }
    
    private var user: User {
        if let user = post.user {
            return user
        }
        return User.MOCK_USERS[0]
    }
    private var attributedCaption: AttributedString {
        var attString = AttributedString("\(name) \(caption)")
        if let range = attString.range(of: name) {
            attString[range].font = .footnote.bold()
        }
        return attString
    }
    
    
    var body: some View {
        VStack {
            //DP & Title
            dpAndNameView
            
            //Post image
            postImageView
            
            //Action buttons
            actionButtons
            
            //Like count label
            likeLabel
            
            //Caption Label
            captionLabel
            
            //Posted time Label
            postedTimeLabel
        }
    }
}

extension FeedCell {
    
    var dpAndNameView: some View {
        return HStack {
            CircularProfileImageView(user: user, imageSize: .small)
            Text(user.fullname ?? "Anonymous")
                .font(.footnote)
                .fontWeight(.semibold)
            Spacer()
                
        }
        .padding(.leading, 10)
        .padding(.bottom, 4)
    }
    
    var postImageView: some View {
        return KFImage(URL(string: post.imageURL))
            .resizable()
            .scaledToFill()
            .frame(height: 400)
            .clipShape(Rectangle())
    }
    
    var actionButtons: some View {
        HStack(spacing: 20) {
            Button {
                
            } label: {
                Image(systemName: "heart")
                    .imageScale(.large)
                    .foregroundStyle(Color.black)
                    .font(.headline)
                    .frame(width: 30, height: 30)
            }
            
            
            Button {
                
            } label: {
                Image(systemName: "bubble")
                    .imageScale(.large)
                    .foregroundStyle(Color.black)
                    .font(.headline)
                    .frame(width: 30, height: 30)
            }
            
            
            Button {
                
            } label: {
                Image(systemName: "paperplane")
                    .imageScale(.large)
                    .foregroundStyle(Color.black)
                    .font(.headline)
                    .frame(width: 30, height: 30)
            }
            
            Spacer()
        }
        .padding(.leading, 10)
        .padding(.top, 4)

    }
    
    var likeLabel: some View {
        return Text("\(post.likes) Likes")
            .font(.footnote)
            .fontWeight(.semibold)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.leading, 14)
            .padding(.top, 4)
    }
    
    var captionLabel: some View {
        HStack {
            Text(attributedCaption)
        }
        .font(.footnote)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.leading, 14)
        .padding(.top, 4)
    }
    
    var postedTimeLabel: some View {
        Text("6h ago")
            .font(.footnote)
            .fontWeight(.semibold)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.leading, 14)
            .padding(.top, 4)
            .foregroundStyle(Color.gray)
    }
}

#Preview {
    FeedCell(post: Post.MOCK_POSTS[0])
}
