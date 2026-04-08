//
//  AuthView.swift
//  EventFlow
//
//  Created by admin on 4/8/26.
//

import SwiftUI

struct AuthView: View {
    @Binding var isLoggedIn: Bool

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("Welcome to EventFlow")
                    .font(.largeTitle).bold()

                // 2. Now $isLoggedIn is in scope and can be passed
                NavigationLink("Sign Up") {
                    SignupView(isLoggedIn: $isLoggedIn)
                }

                NavigationLink("Login") {
                    LoginView(isLoggedIn: $isLoggedIn)
                }
            }
        }
    }
}
