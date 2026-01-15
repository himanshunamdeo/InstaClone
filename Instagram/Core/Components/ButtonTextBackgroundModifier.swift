//
//  ButtonModifier.swift
//  Instagram
//
//  Created by Himanshu Namdeo on 02/01/26.
//

import SwiftUI

struct ButtonTextBackgroundModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .fontWeight(.bold)
            .padding()
            .frame(maxWidth: .infinity)
            .foregroundStyle(Color.white)
            .font(.subheadline)
            .background(Color.blue)
            .cornerRadius(10)
            .padding()
    }
}

extension View {
    func modifyButtonTextBackground() -> some View {
        modifier(ButtonTextBackgroundModifier())
    }
}
