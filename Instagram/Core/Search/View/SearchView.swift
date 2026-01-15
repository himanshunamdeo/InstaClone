//
//  SearchView.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 27/12/25.
//

import SwiftUI

struct SearchView: View {
    
    @State var searchText = String()
    @StateObject var searchViewModel = SearchViewModel()
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 20) {
                    ForEach(searchViewModel.users) { user in
                        NavigationLink(value: user) {
                            userCellView(user)
                        }
                    }
                }
                .padding(.top, 10)
                .searchable(text: $searchText, prompt: "Search")
            }
            .navigationDestination(for: User.self, destination: { user in
                ProfileView(user: user)
            })
            .navigationTitle("Explore")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

extension SearchView {
    
    fileprivate func userCellView(_ user: User) -> some View {
        HStack {
            CircularProfileImageView(user: user, imageSize: .small)
            
            VStack(alignment: .leading) {
                Text(user.userName)
                    .fontWeight(.bold)
                
                if let fullname = user.fullname {
                    Text(fullname)
                }
                
            }
            .font(.footnote)
            
            Spacer()
        }
        .foregroundStyle(Color.black)
        .padding(.leading)
    }
}


#Preview {
    SearchView()
}
