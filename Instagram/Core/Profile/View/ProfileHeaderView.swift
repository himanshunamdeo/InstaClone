//
//  ProfileHeaderView.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 09/01/26.
//

import SwiftUI

struct ProfileHeaderView: View {
    
    let user: User
    @State var showEditProfile = false
    
    var body: some View {
        VStack {
            
            //DP and stats
            headerView
            
            // Name and Bio
            nameAndBioTexts
            
            //Edit Profile button
            editProfileButton
        }
    }
}

extension ProfileHeaderView {
    
    var headerView: some View {
        return HStack(alignment: .center) {
            CircularProfileImageView(user: user, imageSize: .large)
            
            Spacer()
            
            UserStatsView(count: 0, statName: "Posts")
            
            Spacer()
            
            UserStatsView(count: 0, statName: "Followers")
            
            Spacer()
            
            UserStatsView(count: 0, statName: "Following")
        }
        .padding(.horizontal)
    }
    
    var nameAndBioTexts: some View {
        return VStack(alignment: .leading, spacing: 4) {
            Text(user.userName)
                .font(.footnote)
                .fontWeight(.semibold)
            Text(user.bio ?? "")
                .font(.footnote)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
    }
    
    var editProfileButton: some View {
        return Button {
            if user.isCurrentUser {
                showEditProfile.toggle()
            } else {
                
            }
        } label: {
            Text(user.isCurrentUser ? "Edit Profile": "Follow")
                .font(.subheadline)
                .fontWeight(.bold)
                .frame(maxWidth: .infinity)
                .padding()
                .background(user.isCurrentUser ? .white : Color(.systemBlue))
                .foregroundStyle(user.isCurrentUser ? Color.black : .white)
                .cornerRadius(10)
                .overlay {
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(user.isCurrentUser ? Color.gray : Color(.systemBlue), lineWidth: 1)
                }
                .padding(.horizontal)
        }
        .fullScreenCover(isPresented: $showEditProfile) {
            EditProfileView(user: user)
        }
    }
}

#Preview {
    ProfileHeaderView(user: User.MOCK_USERS[0])
}
