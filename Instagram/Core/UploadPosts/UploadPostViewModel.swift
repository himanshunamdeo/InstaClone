//
//  UploadPostViewModel.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 06/01/26.
//

import Foundation
import PhotosUI
import Combine
import SwiftUI
import FirebaseAuth
import Firebase
import FirebaseFirestore

protocol UploadPostViewModelProtocol {
    
}

class UploadPostViewModel: UploadPostViewModelProtocol, ObservableObject {
    
    @Published var selectedImage: PhotosPickerItem? {
        didSet {
            Task {
                if let selectedImage = selectedImage {
                    await loadImage(fromItem: selectedImage)
                }
            }
        }
    }
    
    @Published var postImage: Image?
    private var uiImage: UIImage?
    
    func loadImage(fromItem item: PhotosPickerItem?) async {
        guard let item = item else { return }
        guard let data = try? await item.loadTransferable(type: Data.self) else { return }
        guard let uiImage = UIImage(data: data) else { return }
        self.uiImage = uiImage
        self.postImage = Image(uiImage: uiImage)
    }
    
    func uploadPost(caption: String) async throws {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        guard let image = self.uiImage else { return }
        
        let postRef = Firestore.firestore().collection("posts").document()
        guard let imageUrl = try await ImageUploaderService.uploadImage(image: image) else { return }
        let post = Post(id: postRef.documentID, ownerId: uid, caption: caption, likes: 0, imageURL: imageUrl, timestamp: Timestamp())
        
        guard let encodedPost = try? Firestore.Encoder().encode(post) else { return }
        try await postRef.setData(encodedPost)
    }
}
