//
//  userStartView.swift
//  instaClone
//
//  Created by ALİ DEVECİ on 31.12.2024.
//

import SwiftUI

struct userStartView: View {
    
    let value: Int
    let text: String
    
    var body: some View {
        VStack{
            Text("\(value)")
                .font(.subheadline)
                .fontWeight(.semibold)
            Text(text)
                .font(.subheadline)
        }
        .frame(width: 76)
    }
}

#Preview {
    userStartView(value: 15, text: "Posts")
}
