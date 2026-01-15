//
//  UserStatsView.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 24/12/25.
//

import SwiftUI

struct UserStatsView: View {
    
    let count: Int
    let statName: String
    
    init(count: Int, statName: String) {
        self.count = count
        self.statName = statName
    }
    
    var body: some View {
        VStack {
            Text("\(count)")
                .font(.subheadline)
            Text(statName)
                .font(.footnote)
        }
    }
}

#Preview {
    UserStatsView(count: 0, statName: "Followers")
}
