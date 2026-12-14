//
//  ListFavorisView.swift
//  Artree
//
//  Created by Apprenant 85 on 07/10/2026.
//


import SwiftUI

struct ListFavorisView: View {
    @State private var searchText: String = ""
    @State var categorie = ""
    @State var showCrea = false
    var body: some View {
        NavigationStack {

            ZStack {
                Color.bleuFArtree
                    .ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        VStack(alignment: .leading, spacing: 0) {
                        HStack {
                            Image("logoArtree")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 70, height: 70)
                                .accessibilityLabel(Text("Logo d'Artree"))
                            Text("Favoris")
                                .font(.custom("DMSerifText-Regular", size: 30))
                                .foregroundStyle(.blancArtree)
                        }
                        Rectangle()
                            .fill(Color.orangeArtree)
                            .frame(height: 1)
                            .padding(.horizontal, -20)
                        }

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
                            

                            Button {
                                showCrea = true
                            } label: {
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
                        HStack {
                            Image(systemName: "line.3.horizontal.decrease.circle")
                                .font(.system(size: 22))
                                .foregroundColor(Color.orangeArtree)
                            Text("Filtrer")
                                .font(.custom("DMSerifText-Regular", size: 23))
                                .foregroundColor(Color.blancArtree)
                        }

                        HStack(spacing: 8) {
                            Button {
                                withAnimation {
                                    categorie = "Art"
                                }
                            } label: {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 18)
                                        .fill(categorie == "Art" ? Color.orangeArtree : Color.grisPArtree)
                                        .stroke(Color.blancArtree, lineWidth: 1)
                                        .frame(width: 70, height: 36)
                                        .cornerRadius(18)
                                    Text("Art")
                                        .foregroundStyle(categorie == "Art" ? Color.blancArtree : Color.grisArtree)
                                        .font(.custom("Inter18pt-SemiBold", size: 14))
                                }
                            }
                            
                            Button {
                                withAnimation {
                                    categorie = "Musique"
                                }
                            } label: {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 18)
                                        .fill(categorie == "Musique" ? Color.orangeArtree : Color.grisPArtree)
                                        .stroke(Color.blancArtree, lineWidth: 1)
                                        .frame(width: 88, height: 36)
                                        .cornerRadius(18)
                                    Text("Musique")
                                        .foregroundStyle(categorie == "Musique" ? Color.blancArtree : Color.grisArtree)
                                        .font(.custom("Inter18pt-SemiBold", size: 14))
                                }
                            }
                            
                            Button {
                                withAnimation {
                                    categorie = "Photo"
                                }
                            } label: {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 18)
                                        .fill(categorie == "Photo" ? Color.orangeArtree : Color.grisPArtree)
                                        .stroke(Color.blancArtree, lineWidth: 1)
                                        .frame(width: 80, height: 36)
                                        .cornerRadius(18)
                                    Text("Photo")
                                        .foregroundStyle(categorie == "Photo" ? Color.blancArtree : Color.grisArtree)
                                        .font(.custom("Inter18pt-SemiBold", size: 14))
                                }
                            }

                            Button {
                                withAnimation {
                                    categorie = "Danse"
                                }
                            } label: {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 18)
                                        .fill(categorie == "Danse" ? Color.orangeArtree : Color.grisPArtree)
                                        .stroke(Color.blancArtree, lineWidth: 1)
                                        .frame(width: 74, height: 36)
                                        .cornerRadius(18)
                                    Text("Danse")
                                        .foregroundStyle(categorie == "Danse" ? Color.blancArtree : Color.grisArtree)
                                        .font(.custom("Inter18pt-SemiBold", size: 14))
                                }
                            }
                            Spacer()
                        }
                        HStack {
                            Text("Collections")
                                .font(.custom("DMSerifText-Regular", size: 30))
                                .foregroundColor(Color.blancArtree)
                            Spacer()
                            ZStack {
                                Circle()
                                    .fill(Color.orangeArtree)
                                    .stroke(Color.blancArtree, lineWidth: 1)
                                    .frame(width: 74, height: 36)
                                
                                Text("\(exemplesFavoris.count)")
                                    .font(.custom("Inter18pt-Medium", size: 14))
                                    .foregroundColor(Color.blancArtree)                            }
                        }

                        HStack(spacing: 20) {

                            NavigationLink {
                                FavorisListDetailView(favoris: exemplesFavoris[0])
                            } label: {
                                VStack(alignment: .leading) {
                                    ZStack {
                                        Image(exemplesFavoris[0].coverImage)
                                            .resizable()
                                            .scaledToFill()
                                            .frame(width: 160, height: 170)
                                            .clipShape(RoundedRectangle(cornerRadius: 20))

                                        Circle()
                                            .fill(Color.orangeArtree)
                                            .frame(width: 30, height: 30)
                                            .offset(x: 55, y: -65)
                                        Text("\(exemplesFavoris[0].events.count + exemplesFavoris[0].posts.count)")
                                            .font(.custom("Inter18pt-SemiBold", size: 14))
                                            .foregroundColor(Color.blancArtree)
                                            .offset(x: 55, y: -65)
                                    }

                                    Text(exemplesFavoris[0].nameFavoris)
                                        .font(.custom("Inter18pt-SemiBold", size: 17))
                                        .foregroundColor(Color.blancArtree)
                                    Text("\(exemplesFavoris[0].events.count + exemplesFavoris[0].posts.count) favoris")
                                        .font(.custom("Inter18pt-Medium", size: 14))
                                        .foregroundColor(Color.grisArtree)
                                }
                            }

                            NavigationLink {
                                FavorisListDetailView(favoris: exemplesFavoris[1])
                            } label: {
                                VStack(alignment: .leading) {
                                    ZStack {
                                        Image(exemplesFavoris[1].coverImage) // <-- Corrigé (exemplesFavoris au lieu d'exempleFavoris)
                                            .resizable()
                                            .scaledToFill()
                                            .frame(width: 160, height: 170)
                                            .clipShape(RoundedRectangle(cornerRadius: 20))

                                        Circle()
                                            .fill(Color.orangeArtree)
                                            .frame(width: 30, height: 30)
                                            .offset(x: 55, y: -65)
                                        Text("\(exemplesFavoris[1].events.count + exemplesFavoris[1].posts.count)")
                                            .font(.custom("Inter18pt-SemiBold", size: 14))
                                            .foregroundColor(Color.blancArtree)
                                            .offset(x: 55, y: -65)
                                    }
                                    Text(exemplesFavoris[1].nameFavoris)
                                        .font(.custom("Inter18pt-SemiBold", size: 17))
                                        .foregroundColor(Color.blancArtree)
                                    Text("\(exemplesFavoris[1].events.count + exemplesFavoris[1].posts.count) favoris")
                                        .font(.custom("Inter18pt-Medium", size: 14))
                                        .foregroundColor(Color.grisArtree)
                                }
                            }
                        }


                        HStack(spacing: 20) {

                            NavigationLink {
                                FavorisListDetailView(favoris: exemplesFavoris[2])
                            } label: {
                                VStack(alignment: .leading) {
                                    ZStack {
                                        Image(exemplesFavoris[2].coverImage)
                                            .resizable()
                                            .scaledToFill()
                                            .frame(width: 160, height: 170)
                                            .clipShape(RoundedRectangle(cornerRadius: 20))

                                        Circle()
                                            .fill(Color.orangeArtree)
                                            .frame(width: 30, height: 30)
                                            .offset(x: 55, y: -65)
                                        Text("\(exemplesFavoris[2].events.count + exemplesFavoris[2].posts.count)")
                                            .font(.custom("Inter18pt-SemiBold", size: 14))
                                            .foregroundColor(Color.blancArtree)
                                            .offset(x: 55, y: -65)
                                    }
                                    Text(exemplesFavoris[2].nameFavoris)
                                        .font(.custom("Inter18pt-SemiBold", size: 17))
                                        .foregroundColor(Color.blancArtree)
                                    Text("\(exemplesFavoris[2].events.count + exemplesFavoris[2].posts.count) favoris")
                                        .font(.custom("Inter18pt-Medium", size: 14))
                                        .foregroundColor(Color.grisArtree)
                                }
                            }

                            NavigationLink {
                                FavorisListDetailView(favoris: exemplesFavoris[3])
                            } label: {
                                VStack(alignment: .leading) {
                                    ZStack {
                                        Image(exemplesFavoris[3].coverImage)
                                            .resizable()
                                            .scaledToFill()
                                            .frame(width: 160, height: 170)
                                            .clipShape(RoundedRectangle(cornerRadius: 20))

                                        Circle()
                                            .fill(Color.orangeArtree)
                                            .frame(width: 30, height: 30)
                                            .offset(x: 55, y: -65)
                                        Text("\(exemplesFavoris[3].events.count + exemplesFavoris[3].posts.count)")
                                            .font(.custom("Inter18pt-SemiBold", size: 14))
                                            .foregroundColor(Color.blancArtree)
                                            .offset(x: 55, y: -65)
                                    }
                                    Text(exemplesFavoris[3].nameFavoris)
                                        .font(.custom("Inter18pt-SemiBold", size: 17))
                                        .foregroundColor(Color.blancArtree)
                                    Text("\(exemplesFavoris[3].events.count + exemplesFavoris[3].posts.count) favoris")
                                        .font(.custom("Inter18pt-Medium", size: 14))
                                        .foregroundColor(Color.grisArtree)
                                }
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 100)
                }
            }
            .fullScreenCover(isPresented: $showCrea) {
                FavCreaView()
                    .presentationBackground(.clear)
            }
        }
    }
}

#Preview {
    ListFavorisView()
}
