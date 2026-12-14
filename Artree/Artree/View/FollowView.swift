//
//  FollowView.swift
//  Artree
//
//  Created by Apprenant 85 on 07/10/2026.
//

import SwiftUI

struct FollowView: View {
    @State var choix = "Abonnements"
    @State private var searchText: String = ""

    var body: some View {
        ZStack {
            Color.bleuFArtree
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 16) {

                    Text("Communauté")
                        .font(.custom("DMSerifText-Regular", size: 30))
                        .foregroundStyle(.blancArtree)
                        .padding(.top, 20)

                    Divider()
                        .frame(height: 1)
                        .overlay(Color.orangeArtree)
                        .padding(.horizontal, -20)

                    HStack {
                        Button {
                            choix = "Abonnements"
                        } label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 13)
                                    .fill(choix == "Abonnements" ? Color.orangeArtree : Color.grisPArtree)
                                    .stroke(Color.blancArtree, lineWidth: 1)
                                    .frame(width: 140, height: 40)
                                Text("ABONNEMENTS")
                                    .foregroundStyle(choix == "Abonnements" ? Color.blancArtree : Color.orangeArtree)
                                    .bold()
                                    .font(.custom("Inter18pt-Regular", size: 14))
                            }
                        }

                        Button {
                            choix = "Abonnés"
                        } label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 13)
                                    .fill(choix == "Abonnés" ? Color.orangeArtree : Color.grisPArtree)
                                    .stroke(Color.blancArtree, lineWidth: 1)
                                    .frame(width: 120, height: 40)
                                Text("ABONNÉS")
                                    .foregroundStyle(choix == "Abonnés" ? Color.blancArtree : Color.orangeArtree)
                                    .bold()
                                    .font(.custom("Inter18pt-Regular", size: 14))
                            }
                        }

                        Spacer()
                    }
                    HStack(spacing: 12) {
                        HStack(spacing: 8) {
                            Image(systemName: "magnifyingglass")
                                .foregroundStyle(.blancArtree)

                            TextField("", text: $searchText, prompt:
                                Text("Recherche un utilisateur...")
                                    .foregroundStyle(.grisArtree.opacity(0.7)))
                                .font(.custom("Inter18pt-Regular", size: 16))
                                .foregroundStyle(.blancArtree)
                                .accentColor(.orangeArtree)
                        }
                        .padding(.horizontal, 12)
                        .frame(maxWidth: .infinity)
                        .frame(height: 48)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.grisPArtree)
                                .stroke(Color.blancArtree, lineWidth: 1)
                        )

                        ZStack {
                            Circle()
                                .fill(Color.grisPArtree)
                                .stroke(Color.blancArtree, lineWidth: 1)
                                .frame(width: 48, height: 48)
                            Image(systemName: "person.fill.badge.plus")
                                .foregroundStyle(.orangeArtree)
                                .font(.title3)
                        }
                    }

                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                        ForEach(membres) { membre in
                            if membre.statut == choix {
                                HStack(spacing: 8) {
                                    Image(membre.photo)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 45, height: 45)
                                        .clipShape(RoundedRectangle(cornerRadius: 13))
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 13)
                                                .stroke(Color.blancArtree.opacity(1), lineWidth: 1)
                                        )

                                    VStack(alignment: .leading, spacing: 6) {
                                        Text(membre.name)
                                            .foregroundStyle(.blancArtree)
                                            .bold()
                                            .font(.custom("Inter18pt-Regular", size: 14))
                                        Text(choix == "Abonnements" ? "Suivi(e)" : "Te suit")
                                            .foregroundStyle(.orangeArtree)
                                            .bold()
                                            .font(.custom("Inter18pt-Regular", size: 14))
                                    }
                                    Spacer(minLength: 0)
                                }
                                .padding(.horizontal, 10)
                                .frame(maxWidth: .infinity)
                                .frame(height: 65)
                                .background(
                                    RoundedRectangle(cornerRadius: 13)
                                        .fill(Color.grisPArtree)
                                        .stroke(Color.blancArtree.opacity(0.3), lineWidth: 1)
                                )
                            }
                        }
                    }
                }
                .padding(.horizontal, 20)
            }
        }
    }
}

#Preview {
    FollowView()
}
