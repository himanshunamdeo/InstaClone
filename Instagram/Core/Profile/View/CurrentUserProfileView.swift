//
//  CurrentUserProfileView.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 05/01/26.
//

import SwiftUI

struct CurrentUserProfileView: View {
    let user: User
    
    var body: some View {
        NavigationStack {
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
            .toolbar {
                Button {
                    AuthService.shared.signout()
                } label: {
                    Image(systemName: "line.3.horizontal")
                }

            }
        }
    }
}

extension CurrentUserProfileView {
    
    var postGridView: some View {
        return PostGridView(user: user)
        .padding()
    }
}

#Preview {
    CurrentUserProfileView(user: User.MOCK_USERS[0])
}
