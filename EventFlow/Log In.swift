//
//  Log In.swift
//  EventFlow
//
//  Created by admin on 4/8/26.
//

import SwiftUI
struct LoginView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var showingAlert = false
    @State private var alertMessage = ""
    
    @Binding var isLoggedIn: Bool
    
    var body: some View {
        // 1. Wrap everything in a NavigationStack
        NavigationStack {
            VStack(spacing: 30) {
                Spacer()
                
                Text("EventFlow")
                    .font(.system(size: 40, weight: .bold, design: .rounded))
                    .foregroundColor(.blue)
                
                VStack(spacing: 15) {
                    TextField("Email", text: $email)
                        .keyboardType(.emailAddress)
                        .autocapitalization(.none)
                        .disableAutocorrection(true)
                        .padding()
                        .background(Color(UIColor.secondarySystemBackground))
                        .cornerRadius(10)
                    
                    SecureField("Password", text: $password)
                        .padding()
                        .background(Color(UIColor.secondarySystemBackground))
                        .cornerRadius(10)
                }
                
                Button(action: {
                    loginUser()
                }) {
                    Text("Login")
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(10)
                        .shadow(radius: 5)
                }
                
                HStack {
                    Text("Don't have an account?")
                        .foregroundColor(.gray)
                    NavigationLink("Sign Up") {
                        SignupView(isLoggedIn: $isLoggedIn)
                    }
                    .foregroundColor(.blue) // Ensure it looks like a link
                }
                
                Spacer()
            }
            .padding()
        } // End of NavigationStack
        .alert(alertMessage, isPresented: $showingAlert) {
            Button("OK", role: .cancel) { }
        }
        .onTapGesture {
            hideKeyboard()
        }
    }
    func loginUser() {
        if email.isEmpty || password.isEmpty {
            alertMessage = "Please fill in all fields."
            showingAlert = true
            return
        }
        
        // Simulating success
        if email.lowercased() == "user@test.com" && password == "password" {
            withAnimation {
                isLoggedIn = true
            }
        } else {
            alertMessage = "Invalid email or password."
            showingAlert = true
        }
    }
}

// MARK: - Keyboard Dismiss Helper
#if canImport(UIKit)
extension View {
    func hideKeyboard() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}
#endif  canImport(UIKit)

#Preview {
    LoginView(isLoggedIn: .constant(false))
}
