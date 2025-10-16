//
//  LoginViewModel.swift
//  instaClone
//
//  Created by ALİ DEVECİ on 6.02.2025.
//

import Foundation

class LoginViewModel: ObservableObject {
    @Published var email = ""
    @Published var password = ""
    
    func signIn() async throws{
        try await AuthService.shared.login(withEmail: email, password: password)
    }
}
