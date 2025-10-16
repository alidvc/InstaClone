//
//  EditProfileView.swift
//  instaClone
//
//  Created by ALİ DEVECİ on 10.02.2025.
//

import SwiftUI
import PhotosUI

struct EditProfileView: View {
    
    @Environment(\.dismiss) var dismiss
    @StateObject var viewModel: EditProfileViewModel
    
    init(user: User){
        self._viewModel = StateObject(wrappedValue: EditProfileViewModel(user: user))
    }

    
    var body: some View {
        VStack{
            //ToolBar
            VStack {
                HStack{
                    Button("Cancel"){
                        dismiss()
                    }
                    Spacer()
                    Text("Edit Profile")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                    Spacer()
                    Button("Done"){
                        Task{
                            try await viewModel.updateUserData()
                        }
                    }
                    .font(.subheadline)
                    .fontWeight(.bold)
                }
                .padding()
                
                Divider()
            }
            PhotosPicker(selection: $viewModel.selectedImage){
                VStack{
                    if let image = viewModel.profileImage{
                        image
                            .resizable()
                            .foregroundStyle(.white)
                            .background(.gray)
                            .clipShape(Circle())
                            .frame(width: 100, height: 100)
                    } else{
                        Image(systemName: "person")
                            .resizable()
                            .foregroundStyle(.white)
                            .background(.gray)
                            .clipShape(Circle())
                            .frame(width: 100, height: 100)  
                    }
                    
                    Text("Edit profile picture")
                        .font(.footnote)
                        .fontWeight(.semibold)
                    Divider()
                }
            }
            .padding(.vertical, 8)
            VStack{
                EditProfileRowView(title: "Name", placeholder: "enter your name", text: $viewModel.fullname )
                EditProfileRowView(title: "Bio ", placeholder: "enter your name", text: $viewModel.fullname )
            }
            Spacer()
        }
    }
}

#Preview {
    EditProfileView(user: User.MOCK_USER[0])
}
