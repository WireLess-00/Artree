//
//  PostCardView.swift
//  Artree
//
//  Created by Apprenant 85 on 14/10/2026.
//

import SwiftUI

struct PostCardView: View {
    @Binding var post: Post

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 10) {
                Image(post.ppUserPost)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 32, height: 32)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(Color.grisArtree, lineWidth: 1))
                Text(post.mentionUserPost)
                    .font(.custom("Inter18pt-Regular", size: 14))
                    .foregroundStyle(.blancArtree)
            }

            if !post.imagePost.isEmpty {
                Image(post.imagePost)
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: .infinity)
                    .frame(height: 180)
                    .clipShape(RoundedRectangle(cornerRadius: 15))
            }

            Text(post.text)
                .font(.custom("Inter18pt-Regular", size: 13))
                .foregroundStyle(.blancArtree)
                .padding(14)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(RoundedRectangle(cornerRadius: 15).fill(Color.orangeArtree))

            HStack {
                HStack {
                    Image(systemName: "message.fill")
                    Text("\(post.commentsCount)")
                }
                Spacer()
                Button {
                    if post.favIcon == "star.circle" {
                        post.favIcon = "star.circle.fill"
                        post.favoritesCount += 1
                    } else {
                        post.favIcon = "star.circle"
                        post.favoritesCount -= 1
                    }
                } label: {
                    HStack {
                        Image(systemName: post.favIcon)
                        Text("\(post.favoritesCount)")
                    }
                }
                Spacer()
                Image(systemName: "square.and.arrow.up")
                Spacer()
                Button {
                    post.likeIcon = post.likeIcon == "hand.thumbsup" ? "hand.thumbsup.fill" : "hand.thumbsup"
                    post.dislikeIcon = "hand.thumbsdown"
                } label: {
                    Image(systemName: post.likeIcon)
                }
                Spacer()
                Button {
                    post.dislikeIcon = post.dislikeIcon == "hand.thumbsdown" ? "hand.thumbsdown.fill" : "hand.thumbsdown"
                    post.likeIcon = "hand.thumbsup"
                } label: {
                    Image(systemName: post.dislikeIcon)
                }
                Spacer()
                Button {
                    post.flagIcon = post.flagIcon == "flag" ? "flag.fill" : "flag"
                } label: {
                    Image(systemName: post.flagIcon)
                }
            }
            .font(.custom("Inter18pt-Regular", size: 13))
            .foregroundStyle(.blancArtree)
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 15)
                .fill(Color.grisPArtree)
                .stroke(Color.grisArtree.opacity(0.4), lineWidth: 1)
        )
    }
}
