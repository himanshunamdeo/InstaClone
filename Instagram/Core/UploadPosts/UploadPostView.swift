//
//  UploadPostView.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 06/01/26.
//

import SwiftUI
import PhotosUI
import Combine

struct UploadPostView: View {
    
    @State private var captionText = ""
    @State private var imagePickerPresented = false
    @StateObject private var uploadViewModel: UploadPostViewModel = UploadPostViewModel()
    @Binding var tabIndex: Int
    @State var isLoading = false
    var body: some View {
        ZStack {
            VStack {
                
                headerView
                
                imageAndCaptionView
                
                Spacer()
            }
            .onAppear {
                imagePickerPresented.toggle()
            }
            .photosPicker(isPresented: $imagePickerPresented, selection: $uploadViewModel.selectedImage)
            
            if isLoading {
                loadingView
            }
        }
    }
    
    func clearAnddismissView() {
        captionText = ""
        uploadViewModel.selectedImage = nil
        uploadViewModel.postImage = nil
        tabIndex = 0
    }
}

extension UploadPostView {
    
    fileprivate var headerView: some View {
        HStack {
            Button {
                clearAnddismissView()
            } label: {
                Text("Cancel")
            }
            
            Spacer()
            
            Text("Upload Post")
                .fontWeight(.semibold)
            
            Spacer()
            
            Button {
                isLoading = true
                Task {
                    try await uploadViewModel.uploadPost(caption: captionText)
                    isLoading = false
                    clearAnddismissView()
                }
            } label: {
                Text("Upload")
                    .fontWeight(.semibold)
            }
        }
        .padding(.horizontal)
    }
    
    fileprivate var imageAndCaptionView: some View {
        HStack(spacing: 8) {
            if let image = uploadViewModel.postImage {
                image
                    .resizable()
                    .scaledToFill()
                    .frame(width: 100, height: 100)
                    .clipped()
            }
            
            TextField("Enter your Caption...", text: $captionText, axis: .vertical)
        }
        .padding()
    }
}


extension View {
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
#Preview {
    UploadPostView(tabIndex: .constant(0))
}

