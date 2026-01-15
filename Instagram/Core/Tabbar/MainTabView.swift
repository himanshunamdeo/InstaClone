//
//  MainTabView.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 24/12/25.
//

import SwiftUI

struct MainTabView: View {
    
    let currentUser: User
    
    @State var selectionIndex = 0
    var body: some View {
        TabView(selection: $selectionIndex) {
            
            Tab("", systemImage: "house", value: 0) {
                FeedView()
            }

            Tab("", systemImage: "magnifyingglass", value: 1) {
                SearchView()
            }
            
            Tab("", systemImage: "plus.square", value: 2) {
                UploadPostView(tabIndex: $selectionIndex)
            }
            
            Tab("", systemImage: "heart", value: 3) {
                
            }
            
            Tab("", systemImage: "person", value: 4) {
                CurrentUserProfileView(user: currentUser)
            }
        }
        .accentColor(.gray)
    }
}

#Preview {
    MainTabView(currentUser: User.MOCK_USERS[0])
}
