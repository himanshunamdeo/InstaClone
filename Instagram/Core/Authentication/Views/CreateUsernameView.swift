//
//  CreateUsernameView.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 02/01/26.
//

import SwiftUI

struct CreateUsernameView: View {
    
    @EnvironmentObject var viewModel: RegistrationViewModel
    
    var body: some View {
        VStack(spacing: 4) {
            Text("Create Username")
                .font(.title)
                .fontWeight(.heavy)
            Text("Pick a username for your new account. You can always change it later.")
                .font(.footnote)
                .foregroundStyle(Color(.systemGray2))
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            TextField("Username", text: $viewModel.username)
                .textFieldModifier()
                .padding(.top)
            
            
            NavigationLink {
                CreatePasswordView()
            } label: {
                Text("Next")
                    .modifyButtonTextBackground()
            }

            Spacer()
        }

    }
}

#Preview {
    CreateUsernameView()
}
