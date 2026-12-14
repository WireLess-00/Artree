//
//  FavorisListDetailView.swift
//  Artree
//

import SwiftUI

struct FavorisListDetailView: View {
    let favoris: Favoris
    @Environment(\.dismiss) var dismiss
    @State var onglet = "evenements"
    @State private var posts: [Post] = []
    var body: some View {
        ZStack {
            Color("bleuFArtree").ignoresSafeArea()

            ScrollView {
                VStack(spacing: 16) {

                    ZStack(alignment: .bottomLeading) {
                        Rectangle()
                            .fill(Color("grisPArtree"))
                            .frame(height: 220)
                            .overlay(Image(favoris.coverImage).resizable().scaledToFill())
                            .clipped()
                        Rectangle()
                            .fill(LinearGradient(colors: [Color.clear, Color("bleuFArtree")], startPoint: .top, endPoint: .bottom))
                            .frame(height: 220)
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Mes Favoris · \(favoris.nameFavoris)")
                                .font(.system(size: 28, weight: .semibold, design: .serif))
                                .foregroundColor(Color("blancArtree"))
                            HStack {
                                Image(systemName: "mappin.circle.fill").foregroundColor(Color("orangeArtree"))
                                Text("Toulouse France · \(favoris.events.count + favoris.posts.count) éléments")
                                    .foregroundColor(Color("grisArtree"))
                            }
                        }
                        .padding(16)
                    }

                    VStack(spacing: 12) {

                        HStack {
                            Button {
                                onglet = "evenements"
                            } label: {
                                VStack(spacing: 8) {
                                    Text("Événements")
                                        .font(.system(size: 20))
                                        .foregroundColor(onglet == "evenements" ? Color("blancArtree") : Color("grisArtree"))
                                    Rectangle()
                                        .fill(onglet == "evenements" ? Color("orangeArtree") : Color.clear)
                                        .frame(width: 40, height: 2)
                                }
                                .frame(maxWidth: .infinity)
                            }
                            Button {
                                onglet = "publications"
                            } label: {
                                VStack(spacing: 8) {
                                    Text("Publications")
                                        .font(.system(size: 20))
                                        .foregroundColor(onglet == "publications" ? Color("blancArtree") : Color("grisArtree"))
                                    Rectangle()
                                        .fill(onglet == "publications" ? Color("orangeArtree") : Color.clear)
                                        .frame(width: 40, height: 2)
                                }
                                .frame(maxWidth: .infinity)
                            }
                        }

                        if onglet == "evenements" {

                            if favoris.events.isEmpty {
                                Text("Aucun événement dans cette collection")
                                    .foregroundColor(Color("grisArtree"))
                                    .padding(.top, 40)
                            }

                            ForEach(favoris.events) { event in
                                NavigationLink {
                                    EventDetailView(event: event)
                                } label: {
                                    HStack(spacing: 12) {
                                        Image(event.imageEvent)
                                            .resizable().scaledToFill()
                                            .frame(width: 90, height: 90)
                                            .clipped().cornerRadius(12)
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text("● ÉVÉNEMENT")
                                                .font(.system(size: 13, weight: .semibold))
                                                .foregroundColor(Color("orangeArtree"))
                                            Text(event.nameEvent)
                                                .font(.system(size: 18, weight: .semibold))
                                                .foregroundColor(Color("blancArtree"))
                                                .multilineTextAlignment(.leading)
                                            Text(event.localisationEvent)
                                                .foregroundColor(Color("grisArtree"))
                                        }
                                        Spacer()
                                    }
                                    .padding(12)
                                    .background(Color("grisPArtree"))
                                    .cornerRadius(16)
                                }
                            }

                        } else {

                            if favoris.posts.isEmpty {
                                Text("Aucune publication dans cette collection")
                                    .foregroundColor(Color("grisArtree"))
                                    .padding(.top, 40)
                            }

                            ForEach($posts) { $post in
                                PostCardView(post: $post)
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                }
            }
            .ignoresSafeArea(edges: .top)

            VStack {
                HStack {
                    Button {
                        dismiss()
                    } label: {
                        ZStack {
                            Circle()
                                .frame(width: 48)
                                .foregroundStyle(Color("grisPArtree"))
                            Image(systemName: "arrow.backward")
                                .foregroundStyle(Color("blancArtree"))
                                .font(.title2)
                        }
                    }
                    Spacer()
                }
                Spacer()
            }
            .padding(.horizontal, 16)
        }
        .toolbar(.hidden, for: .navigationBar)
        .onAppear {
            if posts.isEmpty {
                posts = favoris.posts
            }
        }
    }
}

#Preview {
    NavigationStack {
        FavorisListDetailView(favoris: exemplesFavoris[0])
    }
}
