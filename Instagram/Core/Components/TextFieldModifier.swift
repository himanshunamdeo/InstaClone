//
//  TextFieldModifier.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 02/01/26.
//

import SwiftUI

struct TextFieldModifier: ViewModifier {
    
    func body(content: Content) -> some View {
        content
            .font(.subheadline)
            .padding(12)
            .background(Color(.systemGray6))
            .cornerRadius(10)
            .padding(.horizontal)
    }
    
}

extension View {
    func textFieldModifier() -> some View {
        self.modifier(TextFieldModifier())
    }
}
