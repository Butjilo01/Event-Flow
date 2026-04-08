//
//  Sign Up.swift
//  EventFlow
//
//  Created by admin on 4/8/26.
//

import SwiftUI
struct SignupView: View {
    @Binding var isLoggedIn: Bool // Pass the "radio frequency" binding
    
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    
    var body: some View {
        VStack(spacing: 25) {
            Text("Create Account")
                .font(.largeTitle).bold()
                .foregroundColor(.blue)
            
            VStack(spacing: 15) {
                TextField("Email", text: $email)
                    .padding()
                    .background(Color(UIColor.secondarySystemBackground))
                    .cornerRadius(10)
                
                SecureField("Password", text: $password)
                    .padding()
                    .background(Color(UIColor.secondarySystemBackground))
                    .cornerRadius(10)
                
                SecureField("Confirm Password", text: $confirmPassword)
                    .padding()
                    .background(Color(UIColor.secondarySystemBackground))
                    .cornerRadius(10)
            }
            
            Button(action: {
                // Logic to register user, then:
                isLoggedIn = true
            }) {
                Text("Sign Up")
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(10)
            }
            
            // Link to Login if they already have an account
            NavigationLink("Already have an account? Login") {
                LoginView(isLoggedIn: $isLoggedIn)
            }
        }
        .padding()
    }
}
// MARK: - Preview

#Preview {
    SignupView(isLoggedIn: .constant(false))
}
