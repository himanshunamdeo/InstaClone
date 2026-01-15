//
//  CircularProfileImageView.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 13/01/26.
//

import SwiftUI
import Kingfisher

enum ProfileImageSize {
    case xSmall
    case small
    case medium
    case large
    case xLarge
    
    var dimention: CGFloat {
        switch self {
        case .xSmall:
            return 30
        case .small:
            return 50
        case .medium:
            return 70
        case .large:
            return 90
        case .xLarge:
            return 110
        }
    }
}

struct CircularProfileImageView: View {
    let user: User
    let imageSize: ProfileImageSize
    
    var body: some View {
        if let imageurl = user.profileImageURL {
            KFImage(URL(string: imageurl))
                .resizable()
                .scaledToFill()
                .frame(width: imageSize.dimention, height: imageSize.dimention)
                .clipShape(.circle)
        } else {
            Image("user")
                .resizable()
                .scaledToFill()
                .frame(width: imageSize.dimention, height: imageSize.dimention)
                .clipShape(.circle)
            
        }
    }
}

#Preview {
    CircularProfileImageView(user: User.MOCK_USERS[0], imageSize: .large)
}
