//
//  CompleteSignupView.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 02/01/26.
//

import SwiftUI

struct CompleteSignupView: View {
        
    @EnvironmentObject var viewModel: RegistrationViewModel
    
    var body: some View {
        VStack(spacing: 4) {
            Spacer()
            Text("Welcome to Instagram")
                .font(.title)
                .fontWeight(.heavy)
            Text(viewModel.username)
                .font(.title)
                .fontWeight(.heavy)
            Text("Click below to complete the registration and start using Instagram.")
                .font(.footnote)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
                .padding()
            
            Button {
                Task { try await viewModel.createUser() }
            } label: {
                Text("Complete Sign-up")
                    .modifyButtonTextBackground()
            }

            Spacer()
        }
    }
}

#Preview {
    CompleteSignupView()
}
