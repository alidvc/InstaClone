//
//  CurrentUserProfileView.swift
//  instaClone
//
//  Created by ALİ DEVECİ on 25.01.2025.
//

import SwiftUI

struct CurrentUserProfileView: View {
    
    let user: User
    
    var posts: [Post] {
        return Post.MOCK_POST.filter({ $0.user?.username ==  user.username })
    }
    
    var body: some View {
        NavigationStack{
            ScrollView{
                VStack{
                    //HEADER
                    ProfileHeaderView(user: user)
                    //POSTS
                    PostGridView(posts: posts)
                }
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                ToolbarItem(placement:
                        .navigationBarTrailing){
                            Button{
                                AuthService.shared.signOut()
                            }label: {
                                Image(systemName: "line.3.horizontal")
                                    .foregroundStyle(Color("buttonTextColor"))
                            }
                        }
            }
        }
    }
}


#Preview {
    CurrentUserProfileView(user: User.MOCK_USER[0])
}
