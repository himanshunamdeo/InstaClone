//
//  LoginView.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 27/12/25.
//

import SwiftUI

struct LoginView: View {
    
    @StateObject var loginViewModel = LoginViewModel()
    
    var body: some View {
        NavigationStack {
            VStack {
                
                Spacer()
                
                // logo
                logoView
                
                emailPasswordView
                
                forgetPasswordView
                
                loginButtonView
                
                orDividerView
                
                continueWithFacebookButton
                

                Spacer()
                
                Divider()
                
                signupNavigationView

            }
        }
    }
}

extension LoginView {
    
    fileprivate var logoView: some View {
        Image("instagram_logo")
            .resizable()
            .scaledToFit()
            .frame(width: 200, height: 80)
    }
    
    fileprivate var emailPasswordView: some View {
        VStack {
            TextField("Enter your email", text: $loginViewModel.email)
                .autocapitalization(.none)
                .textFieldModifier()

            SecureField("Password", text: $loginViewModel.password)
                .textFieldModifier()
        }
    }
    
    fileprivate var forgetPasswordView: some View {
        Button {
            
        } label: {
            Text("Forget password?")
                .font(.footnote)
                .fontWeight(.semibold)
                .padding(.top)
                .padding(.trailing)
                .frame(maxWidth: .infinity, alignment: .trailing)
        }
    }
    
    fileprivate var loginButtonView: some View {
        Button {
            Task { try await loginViewModel.signIn() }
        } label: {
            Text("Login")
                .modifyButtonTextBackground()
        }
        .padding(.vertical)
    }
    
    fileprivate var orDividerView: some View {
        HStack {
            Rectangle()
                .frame(width: 120, height: 1)
            
            Text("OR")
                .font(.footnote)
                .fontWeight(.bold)
                .padding(.horizontal)
            
            Rectangle()
                .frame(width: 120, height: 1)
        }
        .foregroundStyle(Color(.systemGray4))

    }
    
    fileprivate var continueWithFacebookButton: some View {
        Button {
            
        } label: {
            HStack {
                Image("facebook_logo")
                    .resizable()
                    .frame(width: 30, height: 30)
                    
                Text("Continue with Facebook")
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundStyle(Color("facebook_color"))
            }
            .padding(12)
            .padding(.horizontal)
        }
        .background {
            RoundedRectangle(cornerRadius: 10)
                .stroke(style: StrokeStyle(lineWidth: 1))
                
        }
        .padding(.top, 15)

    }
    
    fileprivate var signupNavigationView: some View {
        NavigationLink {
            AddEmailView()
        } label: {
            HStack {
                Text("Dont have an account?")
                Text("Sign Up")
                    .fontWeight(.semibold)
            }
        }
        .padding(.vertical)
    }
}

#Preview {
    LoginView()
}
