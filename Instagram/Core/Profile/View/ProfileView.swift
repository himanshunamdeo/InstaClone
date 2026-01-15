//
//  ProfileView.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 24/12/25.
//

import SwiftUI

struct ProfileView: View {
    
    let user: User
    
    var body: some View {
            ScrollView {
                VStack {
                    VStack {
                        
                        ProfileHeaderView(user: user)
                        
                        Divider()
                        
                        //post grid View
                        postGridView
                        
                    }
                }
            }
            .navigationTitle("Profile")
    }
}

extension ProfileView {
    
    var postGridView: some View {
        return PostGridView(user: user)
                    .padding()
    }
}
#Preview {
    ProfileView(user: User.MOCK_USERS[0])
}
