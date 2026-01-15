//
//  EditProfileViewModel.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 09/01/26.
//

import Foundation
import PhotosUI
import SwiftUI
import Combine
import Firebase

class EditProfileViewModel: ObservableObject {
    
    @Published var user: User
    @Published var selectedImage: PhotosPickerItem? {
        didSet {
            Task {
                if let selectedImage = selectedImage {
                    await loadImage(fromItem: selectedImage)
                }
            }
        }
    }
    
    @Published var profileImage: Image?
    @Published var name = ""
    @Published var bio = ""
    
    private var uploadableImage: UIImage?
    
    init(user: User) {
        self.user = user
        if let fullname = user.fullname {
            name = fullname
        }
        
        if let bio = user.bio {
            self.bio = bio
        }
    }
    
    func loadImage(fromItem item: PhotosPickerItem?) async {
        guard let item = item else { return }
        guard let data = try? await item.loadTransferable(type: Data.self) else { return }
        guard let uiImage = UIImage(data: data) else { return }
        uploadableImage = uiImage
        self.profileImage = Image(uiImage: uiImage)
    }
    
    func updateUserData() async throws {
        var data = [String: Any]()
                
        if let image = uploadableImage {
            do {
                let imageURL = try await ImageUploaderService.uploadImage(image: image)
                data["profileImageURL"] = imageURL
            } catch {
                print(error)
            }
            
        }
        if !name.isEmpty && user.fullname != name {
            data["fullname"] = name
        }
        
        if !bio.isEmpty && user.bio != bio {
            data["bio"] = bio
        }
        
        if !data.isEmpty {
            do {
                try await Firestore.firestore().collection("users").document(user.id).updateData(data)
            } catch {
                print(error)
            }
        }
    }
}
