//
//  AddEmailView.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 02/01/26.
//

import SwiftUI

struct AddEmailView: View {

    @EnvironmentObject var viewModel: RegistrationViewModel
    
    var body: some View {
        VStack(spacing: 4) {
            Text("Add your email")
                .font(.title)
                .fontWeight(.heavy)
            Text("You will use this email to signin to you account.")
                .font(.footnote)
                .foregroundStyle(Color(.systemGray2))
                .multilineTextAlignment(.center)
            
            TextField("Email", text: $viewModel.email)
                .textFieldModifier()
                .padding(.top)
            
            NavigationLink {
                CreateUsernameView()
            } label: {
                Text("Next")
                    .modifyButtonTextBackground()
            }

            Spacer()
        }
    }
}

extension AddEmailView {
    
}

#Preview {
    AddEmailView()
}
