//
//  LoginView.swift
//  instaClone
//
//  Created by ALİ DEVECİ on 21.01.2025.
//

import SwiftUI

struct LoginView: View {
    @StateObject var viewModel = LoginViewModel()
    var body: some View {
        NavigationStack{
            Spacer()
            Image("ınstagram_logo")
                .resizable()
                .scaledToFit()
                .frame(width: 220, height: 100)
            
            VStack(spacing: 12){
                TextField("Enter your email", text: $viewModel.email)
                    .autocapitalization(.none)
                    .modifier(IGTextFieldModifier())
                SecureFieldWithButton("Enter your password", text: $viewModel.password)
            }
            Button {
                Task{
                    try await viewModel.signIn()
                }
            } label: {
                Text("Login")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(Color("buttonTextColor"))
                    .padding()
            }
            .frame(maxWidth: .infinity, alignment: .center)
            .overlay(
                RoundedRectangle(cornerRadius: 6)
                    .stroke(Color("buttonTextColor"), lineWidth: 1)
            )
            .padding(.horizontal, 24)
            .padding(.top, 12)
            
            Button {
                print("Forgot Password")
            } label: {
                Text("Forgot Password ?")
                    .font(.footnote)
                    .fontWeight(.semibold)
                    .padding(.top)
                    .padding(.trailing, 28)
            }
            .frame(maxWidth: .infinity, alignment: .trailing)
            HStack{
                Rectangle()
                    .frame(height: 0.5)
                Text("OR")
                Rectangle()
                    .frame(height: 0.5)
            }
            .padding(.horizontal, 24)
            .foregroundStyle(.gray)
            
            HStack{
                Image("facebook")
                    .resizable()
                    .frame(width: 20, height: 20)
                    .clipShape(Circle())
                Text("Continue with Facebook")
                    .font(.footnote)
                    .fontWeight(.semibold)
                    .foregroundStyle(Color(.systemBlue))
            }
            .padding(.top, 8)
            
            Spacer()
            
            Divider()
            NavigationLink{
                AddEmailView()
                    .navigationBarBackButtonHidden(true)
            }label: {
                HStack{
                    Text("Don't have an account ?")
                    
                    Text("Sign up")
                        .fontWeight(.semibold)
                }
            }
            .padding(.vertical, 16)
        }
    }
}

#Preview {
    LoginView()
}
