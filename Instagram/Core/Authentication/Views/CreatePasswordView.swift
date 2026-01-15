//
//  CreatePasswordView.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 02/01/26.
//

import SwiftUI

struct CreatePasswordView: View {
    
    @EnvironmentObject var viewModel: RegistrationViewModel
    
    var body: some View {
        VStack(spacing: 4) {
            Text("Create Password")
                .font(.title)
                .fontWeight(.heavy)
            Text("Your password atleast 6 character in length.")
                .font(.footnote)
                .foregroundStyle(Color(.systemGray2))
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            SecureField("Password", text: $viewModel.password)
                .textFieldModifier()
                .padding(.top)
            
            
            NavigationLink {
                CompleteSignupView()
            } label: {
                Text("Next")
                    .modifyButtonTextBackground()
            }

            Spacer()
        }

    }
}

#Preview {
    CreatePasswordView()
}
