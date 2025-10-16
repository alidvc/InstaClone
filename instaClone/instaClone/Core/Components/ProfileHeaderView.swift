//
//  ProfileHeaderView.swift
//  instaClone
//
//  Created by ALİ DEVECİ on 25.01.2025.
//

import SwiftUI

struct ProfileHeaderView: View {
    let user: User
    
    @State private var showEditProfile = false
    
    var body: some View {
        VStack(spacing: 10){
            //Profil Kartı
            HStack{
                Image(user.profileImageURL ?? "")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 80, height: 80)
                    .clipShape(Circle())
                Spacer()
                HStack(spacing: 8){
                    userStartView(value: 21, text: "Posts")
                    userStartView(value: 10, text: "Followers")
                    userStartView(value: 1, text: "Following")
                }
                
            }.padding(.horizontal)
            //İsim ve açıklama kısmı
            VStack(alignment: .leading, spacing: 4){
                
                if let fullName = user.fullName{
                    Text(fullName)
                        .font(.footnote)
                        .fontWeight(.semibold)
                }
                
                if let bio = user.bio{
                    Text(bio)
                        .font(.footnote)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal)
            //Edit Profil Butonu
            Button{
                if user.isCurrentUser{
                    showEditProfile.toggle()
                } else{
                    print("Takip edildi...")
                }
            } label:{
                Text(user.isCurrentUser ?  "Edit Profile" : "Follow")
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .frame(width: 369, height: 32)
                    .background(user.isCurrentUser ? .white : .blue)
                    .foregroundStyle(user.isCurrentUser ? .black : .white)
                    .foregroundStyle(Color("buttonTextColor"))
                    .cornerRadius(6)
                    .overlay(
                        RoundedRectangle(cornerRadius: 6)
                            .stroke(user.isCurrentUser ? .gray : .clear, lineWidth: 1)
                    )
            }
            Divider()
        }
        .fullScreenCover(isPresented: $showEditProfile, content: {
            EditProfileView(user: user)
        })
    }
}

#Preview {
    ProfileHeaderView(user: User.MOCK_USER[0])
}
