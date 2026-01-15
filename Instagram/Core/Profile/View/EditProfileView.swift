//
//  EditProfileView.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 09/01/26.
//

import SwiftUI
import PhotosUI
import Combine

struct EditProfileView: View {
    
    @Environment(\.dismiss) var dismiss
    @StateObject private var editProfileViewModel: EditProfileViewModel
    @State private var isLoading = false
    
    let user: User
    
    init(user: User) {
        self.user = user
        self._editProfileViewModel = StateObject(wrappedValue: EditProfileViewModel(user: user))
    }
    
    var body: some View {
        ZStack {
            VStack {
                
                headerView
                Divider()
                
                PhotosPicker(selection: $editProfileViewModel.selectedImage) {
                    editProfilePictureView
                }
                
                
                Divider()
                
                editProfileInfoView
                
                Spacer()
            }
            
            if isLoading {
                loadingView
            }
        }
    }
}

extension EditProfileView {
    
    var headerView: some View {
        HStack {
            Button {
                dismiss()
            } label: {
                Text("Cancel")
            }
            
            Spacer()
            
            Text("Edit Profile")
                .fontWeight(.semibold)
            
            Spacer()
            
            
            Button {
                isLoading.toggle()
                Task {
                    try await editProfileViewModel.updateUserData()
                    isLoading.toggle()
                    dismiss()
                }
            } label: {
                Text("Done")
                    .fontWeight(.semibold)
            }
        }
        .padding(.horizontal)
    }
    
    var editProfilePictureView: some View {
        VStack {
            
            if let image = editProfileViewModel.profileImage {
                image
                    .resizable()
                    .scaledToFill()
                    .frame(width: 100, height: 100)
                    .clipShape(.circle)
                    .padding(.top)
            } else {
                CircularProfileImageView(user: user, imageSize: .large)
            }
            
            Text("Edit Profile Picture")
                .font(.subheadline)
                .fontWeight(.semibold)
        }
    }
    
    var editProfileInfoView: some View {
        VStack {
            EditProfileInfoRowView(title: "Name", placeholder: "Enter Name", value: $editProfileViewModel.name)
            EditProfileInfoRowView(title: "Bio", placeholder: "Enter Bio", value: $editProfileViewModel.bio)
        }
        .padding()
    }
    
    var loadingView: some View {
        ZStack {
            Color.black.opacity(0.3)
                .ignoresSafeArea()
            VStack {
                ProgressView()
                    .controlSize(.large)
            }
        }
    }
}


struct EditProfileInfoRowView: View {
    let title: String
    let placeholder: String
    
    @Binding var value: String
    
    var body: some View {
        HStack {
            Text(title)
                .padding(.leading, 8)
                .frame(width: 100, alignment: .leading)
            
            VStack {
                TextField(placeholder, text: $value)
                
                Divider()
            }
        }
    }
}

#Preview {
    EditProfileView(user: User.MOCK_USERS[0])
}


