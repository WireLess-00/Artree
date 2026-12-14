//
//  ProfilView.swift
//  Artree
//
//  Created by Apprenant 85 on 07/10/2026.
//

import SwiftUI

struct ProfilView: View {

   @State var user = simpleUser
   @State var showEdit = false
   @State var showFollow = false
   @State var suivi = "Abonnements"
   @State var onglet = "Publications"
   @Namespace var barre

   var body: some View {
       NavigationStack {
           ZStack {
               // Fond arrière
               Color.bleuFArtree
               .ignoresSafeArea()

               ScrollView {
                   VStack(alignment: .leading) {

                       ZStack(alignment: .bottomLeading) {

                           Rectangle()
                               .fill(Color.clear)
                               .frame(height: 155)
                               .overlay(
                                   Image("banner")
                                       .resizable()
                                       .scaledToFill()
                               )
                               .clipped()

                           ZStack {
                               Circle()
                                   .fill(Color.bleuFArtree)
                                   .frame(width: 84, height: 84)
                               Circle()
                                   .fill(Color.grisArtree)
                                   .frame(width: 76, height: 76)
                               Image("pp")
                                   .resizable()
                                   .scaledToFill()
                                   .frame(width: 76, height: 76)
                                   .clipShape(Circle())
                           }
                           .padding(.leading, 16)
                           .offset(y: 42)
                       }

                       HStack {
                           Spacer()
                           Button {
                               showEdit = true
                           } label: {
                               ZStack {
                                   RoundedRectangle(cornerRadius: 10)
                                       .fill(Color.orangeArtree)
                                       .stroke(Color.blancArtree, lineWidth: 1)
                                       .frame(width: 78, height: 30)
                                   Text("Modifier")
                                       .font(.custom("Inter18pt-Medium", size: 14))
                                       .foregroundColor(.blancArtree)
                               }
                           }
                       }
                       .padding(.horizontal, 16)
                       .padding(.vertical, 1)

                       Text(user.nameInUse)
                           .font(.custom("DMSerifText-Regular", size: 30))
                           .foregroundColor(.blancArtree)
                           .padding(.horizontal, 16)
                       Text("@" + user.username)
                           .font(.custom("Inter18pt-SemiBold", size: 15))
                           .foregroundColor(Color.orangeArtree)
                           .padding(.horizontal, 16)
                       Text(user.localisationUser)
                           .font(.custom("Inter18pt-Medium", size: 12))
                           .foregroundColor(.grisArtree)
                           .padding(.horizontal, 16)

                       Text("Biographie :")
                           .font(.custom("Inter18pt-SemiBold", size: 12))
                           .foregroundColor(Color.orangeArtree)
                           .padding(.horizontal, 16)
                           .padding(.top, 10)
                       Text(user.bio)
                           .font(.custom("Inter18pt-Medium", size: 14))
                           .foregroundColor(.blancArtree)
                           .padding(.horizontal, 16)
                       HStack {
                           Button {
                               withAnimation {
                                   suivi = "Abonnements"
                               }
                               showFollow = true
                           } label: {
                               VStack {
                                   Text("\(user.followingCount)")
                                       .font(.custom("Inter18pt-SemiBold", size: 17))
                                       .foregroundColor(suivi == "Abonnements" ? Color.orangeArtree : Color.grisArtree)
                                   Text("Abonnements")
                                       .font(.custom("Inter18pt-Medium", size: 11))
                                       .foregroundColor(.grisArtree)
                               }
                           }
                           .buttonStyle(.plain)
                           .frame(maxWidth: .infinity)

                           Button {
                               withAnimation {
                                   suivi = "Abonnés"
                               }
                               showFollow = true
                           } label: {
                               VStack {
                                   Text("\(user.followersCount)")
                                       .font(.custom("Inter18pt-SemiBold", size: 17))
                                       .foregroundColor(suivi == "Abonnés" ? Color.orangeArtree : Color.grisArtree)
                                   Text("Abonnés")
                                       .font(.custom("Inter18pt-Medium", size: 11))
                                       .foregroundColor(.grisArtree)
                               }
                           }
                           .buttonStyle(.plain)
                           .frame(maxWidth: .infinity)

                           VStack {
                               Text("\(user.eventsCount)")
                                   .font(.custom("Inter18pt-SemiBold", size: 17))
                                   .foregroundColor(.blancArtree)
                               Text("Événements")
                                   .font(.custom("Inter18pt-Medium", size: 11))
                                   .foregroundColor(.grisArtree)
                           }
                           .frame(maxWidth: .infinity)
                       }
                       .padding(.top, 14)

                       Text("PASSIONNÉ PAR :")
                           .font(.custom("Inter18pt-SemiBold", size: 12))
                           .foregroundColor(.grisArtree)
                           .padding(.horizontal, 16)
                           .padding(.top, 14)

                       HStack {
                           ZStack {
                               RoundedRectangle(cornerRadius: 13)
                                   .fill(Color.orangeArtree)
                                   .stroke(Color.blancArtree, lineWidth: 1)
                                   .frame(width: 80, height: 26)
                               Text(user.interests[0])
                                   .font(.custom("Inter18pt-Medium", size: 12))
                                   .foregroundColor(.blancArtree)
                           }
                           ZStack {
                               RoundedRectangle(cornerRadius: 13)
                                   .fill(Color.orangeArtree)
                                   .stroke(Color.blancArtree, lineWidth: 1)
                                   .frame(width: 100, height: 26)
                               Text(user.interests[1])
                                   .font(.custom("Inter18pt-Medium", size: 12))
                                   .foregroundColor(.blancArtree)
                           }
                       }
                       .padding(.horizontal, 16)

                       Text("ARTISTE")
                           .font(.custom("Inter18pt-SemiBold", size: 12))
                           .foregroundColor(.grisArtree)
                           .padding(.horizontal, 16)
                           .padding(.top, 14)

                       HStack {
                           Text(user.artSkills[0].discipline)
                               .font(.custom("Inter18pt-Medium", size: 14))
                               .foregroundColor(.blancArtree)
                           Spacer()
                           ZStack {
                               RoundedRectangle(cornerRadius: 13)
                                   .fill(Color.orangeArtree)
                                   .stroke(Color.blancArtree, lineWidth: 1)
                                   .frame(width: 70, height: 20)
                               Text(user.artSkills[0].experience)
                                   .font(.custom("Inter18pt-SemiBold", size: 11))
                                   .foregroundColor(.blancArtree)
                           }
                       }
                       .padding(.horizontal, 16)
                       .padding(.top, 6)

                       HStack {
                           Text(user.artSkills[1].discipline)
                               .font(.custom("Inter18pt-Medium", size: 14))
                               .foregroundColor(.blancArtree)
                           Spacer()
                           ZStack {
                               RoundedRectangle(cornerRadius: 13)
                                   .fill(Color.orangeArtree)
                                   .stroke(Color.blancArtree, lineWidth: 1)
                                   .frame(width: 70, height: 20)
                               Text(user.artSkills[1].experience)
                                   .font(.custom("Inter18pt-SemiBold", size: 11))
                                   .foregroundColor(.blancArtree)
                           }
                       }
                       .padding(.horizontal, 16)
                       .padding(.top, 6)

                       Text("CONTENU")
                           .font(.custom("Inter18pt-SemiBold", size: 12))
                           .foregroundColor(.grisArtree)
                           .padding(.horizontal, 16)
                           .padding(.top, 14)

                       HStack(alignment: .top) {
                           Button {
                               withAnimation {
                                   onglet = "Publications"
                               }
                           } label: {
                               Text("Publications")
                                   .font(.custom("Inter18pt-SemiBold", size: 12))
                                   .foregroundColor(onglet == "Publications" ? Color.blancArtree : Color.grisArtree)
                                   .padding(.bottom, 8)
                                   .overlay(alignment: .bottom) {
                                       if onglet == "Publications" {
                                           Rectangle()
                                               .fill(Color.orangeArtree)
                                               .frame(height: 2)
                                               .matchedGeometryEffect(id: "barre", in: barre)
                                       }
                                   }
                           }
                           .buttonStyle(.plain)
                           .frame(maxWidth: .infinity)
                           Button {
                               withAnimation {
                                   onglet = "Événements"
                               }
                           } label: {
                               Text("Événements")
                                   .font(.custom("Inter18pt-SemiBold", size: 12))
                                   .foregroundColor(onglet == "Événements" ? Color.blancArtree : Color.grisArtree)
                                   .padding(.bottom, 8)
                                   .overlay(alignment: .bottom) {
                                       if onglet == "Événements" {
                                           Rectangle()
                                               .fill(Color.orangeArtree)
                                               .frame(height: 2)
                                               .matchedGeometryEffect(id: "barre", in: barre)
                                       }
                                   }
                           }
                           .buttonStyle(.plain)
                           .frame(maxWidth: .infinity)
                           Button {
                               withAnimation {
                                   onglet = "Favoris"
                               }
                           } label: {
                               Text("Favoris")
                                   .font(.custom("Inter18pt-SemiBold", size: 12))
                                   .foregroundColor(onglet == "Favoris" ? Color.blancArtree : Color.grisArtree)
                                   .padding(.bottom, 8)
                                   .overlay(alignment: .bottom) {
                                       if onglet == "Favoris" {
                                           Rectangle()
                                               .fill(Color.orangeArtree)
                                               .frame(height: 2)
                                               .matchedGeometryEffect(id: "barre", in: barre)
                                       }
                                   }
                           }
                           .buttonStyle(.plain)
                           .frame(maxWidth: .infinity)
                           Button {
                               withAnimation {
                                   onglet = "Reposts"
                               }
                           } label: {
                               Text("Reposts")
                                   .font(.custom("Inter18pt-SemiBold", size: 12))
                                   .foregroundColor(onglet == "Reposts" ? Color.blancArtree : Color.grisArtree)
                                   .padding(.bottom, 8)
                                   .overlay(alignment: .bottom) {
                                       if onglet == "Reposts" {
                                           Rectangle()
                                               .fill(Color.orangeArtree)
                                               .frame(height: 2)
                                               .matchedGeometryEffect(id: "barre", in: barre)
                                       }
                                   }
                           }
                           .buttonStyle(.plain)
                           .frame(maxWidth: .infinity)
                       }
                       .overlay(alignment: .bottom) {
                           Rectangle()
                               .fill(Color.grisPArtree)
                               .frame(height: 1)
                       }
                       .padding(.horizontal, 16)
                       .padding(.top, 6)
                       .animation(.default, value: onglet)

                       TabView(selection: $onglet) {
                           ZStack {
                               Rectangle()
                                   .fill(Color.grisPArtree)
                                   .frame(height: 200)
                                   .cornerRadius(16)

                               VStack(alignment: .leading) {
                                   HStack {
                                       Image(user.ppProfil)
                                           .resizable()
                                           .scaledToFill()
                                           .frame(width: 30, height: 30)
                                           .clipShape(Circle())
                                       Text(user.nameInUse)
                                           .font(.custom("Inter18pt-SemiBold", size: 13))
                                           .foregroundColor(.blancArtree)
                                       Spacer()
                                   }
                                   Rectangle()
                                       .fill(Color.clear)
                                       .frame(height: 120)
                                       .overlay(
                                           Image("publication")
                                               .resizable()
                                               .scaledToFill()
                                       )
                                       .clipped()
                                       .cornerRadius(8)
                               }
                               .padding(10)
                           }
                           .padding(.horizontal, 16)
                           .padding(.top, 10)
                           .tag("Publications")
                           ZStack {
                               Rectangle()
                                   .fill(Color.grisPArtree)
                                   .frame(height: 200)
                                   .cornerRadius(16)

                               HStack {
                                   VStack(alignment: .leading, spacing: 6) {
                                       Text("VERNISSAGE")
                                           .font(.custom("Inter18pt-SemiBold", size: 11))
                                           .foregroundColor(Color.orangeArtree)
                                       Text("Expo Lumières")
                                           .font(.custom("DMSerifText-Regular", size: 24))
                                           .foregroundColor(.blancArtree)
                                       Text("Samedi 18 octobre · 19h")
                                           .font(.custom("Inter18pt-Medium", size: 13))
                                           .foregroundColor(.blancArtree)
                                       Text("Galerie Nova")
                                           .font(.custom("Inter18pt-Medium", size: 12))
                                           .foregroundColor(.grisArtree)
                                       ZStack {
                                           Rectangle()
                                               .fill(Color.orangeArtree)
                                               .frame(width: 100, height: 26)
                                               .cornerRadius(13)
                                           Text("Je participe")
                                               .font(.custom("Inter18pt-SemiBold", size: 12))
                                               .foregroundColor(.blancArtree)
                                       }
                                       .padding(.top, 6)
                                   }
                                   Spacer()
                               }
                               .padding(16)
                           }
                           .padding(.horizontal, 16)
                           .padding(.top, 10)
                           .tag("Événements")
                           ZStack {
                               Rectangle()
                                   .fill(Color.grisPArtree)
                                   .frame(height: 200)
                                   .cornerRadius(16)

                               VStack(alignment: .leading) {
                                   Text("Dans tes favoris")
                                       .font(.custom("Inter18pt-Medium", size: 11))
                                       .foregroundColor(.grisArtree)
                                   HStack {
                                       Circle()
                                           .fill(Color.grisArtree)
                                           .frame(width: 30, height: 30)
                                       Text("Camille Moreau")
                                           .font(.custom("Inter18pt-SemiBold", size: 13))
                                           .foregroundColor(.blancArtree)
                                       Spacer()
                                   }
                                   Rectangle()
                                       .fill(Color.clear)
                                       .frame(height: 100)
                                       .overlay(
                                           Image("publication")
                                               .resizable()
                                               .scaledToFill()
                                       )
                                       .clipped()
                                       .cornerRadius(8)
                               }
                               .padding(10)
                           }
                           .padding(.horizontal, 16)
                           .padding(.top, 10)
                           .tag("Favoris")
                           ZStack {
                               Rectangle()
                                   .fill(Color.grisPArtree)
                                   .frame(height: 200)
                                   .cornerRadius(16)

                               VStack(alignment: .leading) {
                                   Text("Tu as reposté")
                                       .font(.custom("Inter18pt-Medium", size: 11))
                                       .foregroundColor(.grisArtree)
                                   HStack {
                                       Circle()
                                           .fill(Color.grisArtree)
                                           .frame(width: 30, height: 30)
                                       Text("Théo Marchand")
                                           .font(.custom("Inter18pt-SemiBold", size: 13))
                                           .foregroundColor(.blancArtree)
                                       Spacer()
                                   }
                                   Rectangle()
                                       .fill(Color.clear)
                                       .frame(height: 100)
                                       .overlay(
                                           Image("publication")
                                               .resizable()
                                               .scaledToFill()
                                       )
                                       .clipped()
                                       .cornerRadius(8)
                               }
                               .padding(10)
                           }
                           .padding(.horizontal, 16)
                           .padding(.top, 10)
                           .tag("Reposts")
                       }
                       .tabViewStyle(.page(indexDisplayMode: .never))
                       .frame(height: 220)
                   }
               }
               .ignoresSafeArea(edges: .top)

               VStack {
                   HStack {
                       Spacer()
                       NavigationLink {
                           SettingsView()
                       } label: {
                           ZStack {
                               Circle()
                                   .fill(Color.grisPArtree)
                                   .stroke(Color.blancArtree, lineWidth: 1)
                                   .frame(width: 40, height: 40)
                               Image(systemName: "gearshape")
                                   .foregroundColor(.orangeArtree)
                           }
                       }
                   }
                   .padding(.horizontal, 16)
                   .padding(.top, 8)
                   Spacer()
               }
           }
           .toolbar(.hidden, for: .navigationBar)
           .navigationDestination(isPresented: $showFollow) {
               FollowView(choix: suivi)
           }
       }
       .sheet(isPresented: $showEdit) {
           EditProfilView(user: $user)
       }
   }
}

#Preview {
   ProfilView()
}

