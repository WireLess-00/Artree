//
//  PostView.swift
//  Artree
//
//  Created by Apprenant 85 on 07/10/2026.
//

import SwiftUI

struct PostView: View {
    @State private var searchText: String = ""
    @State private var newComment: String = ""
    @State private var comments: [Comment] = commentsCeramique
    @State private var isOpen: Bool = false
    @State private var posts: [Post] = samplePosts

    var body: some View {
        NavigationStack {
            ZStack {
                Color.bleuFArtree
                    .ignoresSafeArea()

                VStack(spacing: 0) {
                    HStack {
                        Image("logoArtree")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 70, height: 70)
                            .accessibilityLabel(Text("Logo d'Artree"))
                        Text("Publications")
                            .font(.custom("DMSerifText-Regular", size: 30))
                            .foregroundStyle(.blancArtree)
                        Spacer()

                        NavigationLink(destination: NotifView()) {
                            ZStack {
                                Circle()
                                    .fill(Color.bleuFArtree)
                                    .stroke(Color.blancArtree, lineWidth: 1)
                                    .frame(width: 40, height: 40)

                                Image(systemName: "bell.fill")
                                    .foregroundStyle(.orangeArtree)
                            }
                        }
                        .padding(.trailing, 16)
                    }
                    Rectangle()
                        .fill(Color.orangeArtree)
                        .frame(height: 1)

                    HStack(spacing: 20) {
                        HStack(spacing: 8) {
                            Image(systemName: "magnifyingglass")
                                .foregroundStyle(.blancArtree)

                            TextField("", text: $searchText, prompt:
                                Text("Votre recherche")
                                .foregroundStyle(.grisArtree.opacity(0.7)))
                                .font(.custom("Inter18pt-Regular", size: 16))
                                .foregroundStyle(.blancArtree)
                                .accentColor(.orangeArtree)
                        }
                        .padding(.horizontal, 12)
                        .frame(maxWidth: .infinity)
                        .frame(height: 40)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.grisPArtree)
                                .stroke(Color.blancArtree, lineWidth: 1)
                                .frame(width: 310, height: 40))

                        NavigationLink(destination: CreatePostView()) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.orangeArtree)
                                    .stroke(Color.blancArtree, lineWidth: 1)
                                    .frame(width: 55, height: 40)

                                Image(systemName: "plus")
                                    .fontWeight(.bold)
                                    .foregroundStyle(.blancArtree)
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 19)

                    ScrollView(.vertical) {
                        VStack(spacing: 16) {
                            ForEach($posts) { $post in
                                VStack(alignment: .leading, spacing: 12) {
                                    HStack(spacing: 10) {
                                        Image(post.ppUserPost)
                                            .resizable()
                                            .scaledToFill()
                                            .frame(width: 32, height: 32)
                                            .clipShape(Circle())
                                            .overlay(
                                                Circle()
                                                    .stroke(Color.grisArtree, lineWidth: 1)
                                            )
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
                                            .accessibilityLabel(Text(post.namePost))
                                    }
                                    
                                    Text(post.text)
                                        .font(.custom("Inter18pt-Regular", size: 13))
                                        .foregroundStyle(.blancArtree)
                                        .padding(14)
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .background(
                                            RoundedRectangle(cornerRadius: 15)
                                                .fill(Color.orangeArtree)
                                        )

                                    HStack {
                                        Button(action: {
                                            comments = post.comments
                                            isOpen = true
                                        }) {
                                            HStack {
                                                Image(systemName: "message.fill")
                                                Text("\(post.commentsCount)")
                                            }
                                            .foregroundStyle(.blancArtree)
                                        }
                                        Spacer()
                                        Button(action: {
                                            if post.favIcon == "star.circle" {
                                                post.favIcon = "star.circle.fill"
                                                post.favoritesCount += 1
                                            } else {
                                                post.favIcon = "star.circle"
                                                post.favoritesCount -= 1
                                            }
                                        }) {
                                            HStack {
                                                Image(systemName: post.favIcon)
                                                Text("\(post.favoritesCount)")
                                            }
                                            .foregroundStyle(.blancArtree)
                                        }
                                        Spacer()
                                        Image(systemName: "square.and.arrow.up")
                                        Spacer()
                                        Button(action: {
                                            post.likeIcon = post.likeIcon == "hand.thumbsup" ? "hand.thumbsup.fill" : "hand.thumbsup"
                                            post.dislikeIcon = "hand.thumbsdown"
                                        }) {
                                            Image(systemName: post.likeIcon)
                                                .foregroundStyle(.blancArtree)
                                        }
                                        Spacer()
                                        Button(action: {
                                            post.dislikeIcon = post.dislikeIcon == "hand.thumbsdown" ? "hand.thumbsdown.fill" : "hand.thumbsdown"
                                            post.likeIcon = "hand.thumbsup"
                                        }) {
                                            Image(systemName: post.dislikeIcon)
                                                .foregroundStyle(.blancArtree)
                                        }
                                        Spacer()
                                        Button(action: {
                                            post.flagIcon = post.flagIcon == "flag" ? "flag.fill" : "flag"
                                        }) {
                                            Image(systemName: post.flagIcon)
                                                .foregroundStyle(.blancArtree)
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
                        .padding(.horizontal, 16)
                    }

                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Text("COMMENTAIRES")
                                .font(.custom("Inter18pt-SemiBold", size: 18))
                                .foregroundStyle(.blancArtree)
                            Spacer()
                            Button(action: {
                                isOpen = isOpen ? false : true
                            }) {
                                Capsule()
                                    .fill(Color.orangeArtree)
                                    .frame(width: 40, height: 5)
                            }
                        }
                        .padding(.horizontal, 10)
                        .padding(.top, 20)

                        if isOpen {
                            ScrollView(.vertical, showsIndicators: false) {
                                VStack(spacing: 8) {
                                    ForEach(comments) { comment in
                                        VStack(alignment: .leading, spacing: 4) {
                                            HStack(spacing: 8) {
                                                Image(comment.authorPhoto)
                                                    .resizable()
                                                    .scaledToFit()
                                                    .frame(width: 20, height: 20)
                                                    .padding(5)
                                                    .background(
                                                        Circle()
                                                            .stroke(Color.grisArtree, lineWidth: 1)
                                                    )
                                                Text(comment.author)
                                                    .font(.custom("Inter18pt-SemiBold", size: 14))
                                                    .foregroundStyle(.blancArtree)
                                                Spacer()
                                                Text(comment.date)
                                                    .font(.custom("Inter18pt-Regular", size: 11))
                                                    .foregroundStyle(.grisArtree)
                                            }

                                            Text(comment.text)
                                                .font(.custom("Inter18pt-Regular", size: 12))
                                                .foregroundStyle(.blancArtree)

                                            HStack {
                                                Image(systemName: "hand.thumbsup")
                                                Text("\(comment.likes)")
                                                Spacer()
                                                Image(systemName: "flag")
                                                Text("Signaler")
                                            }
                                            .font(.custom("Inter18pt-Regular", size: 12))
                                            .foregroundStyle(.blancArtree)
                                        }
                                        .padding(10)
                                        .background(
                                            RoundedRectangle(cornerRadius: 15)
                                                .fill(Color.bleuFArtree)
                                                .stroke(Color.grisArtree.opacity(0.4), lineWidth: 1)
                                        )
                                    }
                                }
                                .padding(.horizontal, 16)
                            }

                            HStack(spacing: 12) {
                                TextField("", text: $newComment, prompt:
                                        Text("Votre commentaire...")
                                        .foregroundStyle(.grisArtree.opacity(0.7)))
                                    .font(.custom("Inter18pt-Regular", size: 14))
                                    .foregroundStyle(.blancArtree)
                                    .accentColor(.orangeArtree)
                                    .padding(.horizontal, 12)
                                    .frame(height: 40)
                                    .background(
                                        RoundedRectangle(cornerRadius: 15)
                                            .fill(Color.bleuFArtree)
                                            .stroke(Color.grisArtree, lineWidth: 1))
                                Button(action: {
                                }) {
                                    Text("Poster")
                                        .font(.custom("Inter18pt-SemiBold", size: 16))
                                        .foregroundStyle(.blancArtree)
                                        .padding(.horizontal, 16)
                                        .frame(height: 40)
                                        .background(
                                            RoundedRectangle(cornerRadius: 15)
                                                .fill(Color.orangeArtree)
                                        )
                                }
                            }
                            .padding(.horizontal, 16)
                            .padding(.bottom, 12)
                        }
                    }
                    .frame(width: 390, height: isOpen ? 330 : 60, alignment: .top)
                    .background(
                        RoundedRectangle(cornerRadius: 15)
                            .fill(Color.grisPArtree)
                            .stroke(Color.grisArtree, lineWidth: 1.5)
                    )
                }
            }
            .toolbar(.hidden, for: .navigationBar)
        }
    }
}

#Preview {
    PostView()
}

