//
//  RegisterViewModel.swift
//  instaClone
//
//  Created by ALİ DEVECİ on 6.02.2025.
//

import Foundation

class RegisterViewModel: ObservableObject {
    @Published var username = ""
    @Published var password = ""
    @Published var email = ""
    @Published var errorMessage = ""
    
    func createUser() async throws {
        guard validate() else { return }
        
        try await AuthService.shared.createUser(email: email, password: password, username: username)
        username = ""
        password = ""
        email = ""
        errorMessage = ""
    }
    func validate() -> Bool{
        errorMessage = ""
        
        guard !email.trimmingCharacters(in: .whitespaces).isEmpty else {
            errorMessage = "Email is empty"
            return false
        }
        
        guard email.contains("@") && email.contains(".") else {
            errorMessage = "Email is not valid"
            return false
        }
        
        guard !password.trimmingCharacters(in: .whitespaces).isEmpty else {
            errorMessage = "Password is empty"
            return false
        }
        
        guard password.count >= 6 else {
            errorMessage = "Password is too short"
            return false
        }
        
        return true
    }
}
