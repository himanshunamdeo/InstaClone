//
//  RootView.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 24/12/25.
//

import SwiftUI

struct RootView: View {
    
    @StateObject var rootViewModel = RootViewModel()
    @StateObject var registrationViewModel = RegistrationViewModel()
    
    var body: some View {
        Group {
            if rootViewModel.userSession == nil {
                LoginView()
                    .environmentObject(registrationViewModel)
            } else if let currentUser = rootViewModel.currentUser {
                MainTabView(currentUser: currentUser)
            }
        }
    }
}

#Preview {
    RootView()
}
