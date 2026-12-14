//
//  NotifView.swift
//  Artree
//
//  Created by Apprenant 85 on 07/10/2026.
//

import SwiftUI

struct NotifView: View {
    var body: some View {
        ZStack{
            Color.bleuFArtree
                .ignoresSafeArea()

            VStack{
                Text("Notifications")
                    .font(.custom("DMSerifText-Regular", size: 30))
                    .foregroundStyle(.blancArtree)
                Spacer()
                Divider()
                    .frame(height: 1)
                    .overlay(Color.orangeArtree)
                
                ScrollView{
                    HStack{
                        Text("Événement")
                            .foregroundStyle(.blancArtree)
                            .font(.custom("Inter18pt-Bold", size: 22))
                        Spacer()
                        Text("Il y a 6h")
                            .foregroundStyle(.grisArtree)
                            .font(.custom("Inter18pt-Regular", size: 16))
                    }
                    .padding()

                    ZStack{
                        Rectangle()
                            .frame(width: 390, height: 80)
                            .foregroundStyle(.grisPArtree)
                        HStack{
                            Image("PPNotif4")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 60, height: 60)
                                .clipShape(Circle())
                                .overlay(
                                    Circle()
                                        .stroke(Color.grisArtree, lineWidth: 1)
                                )
                            VStack(alignment: .leading){
                                Text("Hit&Dance")
                                    .foregroundStyle(.orangeArtree)
                                    .font(.custom("Inter18pt-Bold", size: 16))
                                Text("a posté un nouvel événement")
                                    .foregroundStyle(.grisArtree)
                                    .font(.custom("Inter18pt-Regular", size: 16))
                            }
                            Spacer()
                            Text("9:41")
                                .foregroundStyle(.grisArtree)
                                .font(.custom("Inter18pt-Regular", size: 16))
                        }
                        .padding(.horizontal)
                    }

                    ZStack{
                        Rectangle()
                            .frame(width: 390, height: 80)
                            .foregroundStyle(.grisPArtree)
                        HStack{
                            Image("PPNotif1")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 60, height: 60)
                                .clipShape(Circle())
                                .overlay(
                                    Circle()
                                        .stroke(Color.grisArtree, lineWidth: 1)
                                )
                            VStack(alignment: .leading){
                                Text("Muséo")
                                    .foregroundStyle(.orangeArtree)
                                    .font(.custom("Inter18pt-Bold", size: 16))
                                Text("Rejoins l'évent ce soir à 19:00")
                                    .foregroundStyle(.grisArtree)
                                    .font(.custom("Inter18pt-Regular", size: 16))
                            }
                            Spacer()
                            Text("9:41")
                                .foregroundStyle(.grisArtree)
                                .font(.custom("Inter18pt-Regular", size: 16))
                        }
                        .padding(.horizontal)
                    }
                    HStack{
                        Text("À Suivre")
                            .foregroundStyle(.blancArtree)
                            .font(.custom("Inter18pt-Bold", size: 22))
                        Spacer()
                        Text("Il y a 8h")
                            .foregroundStyle(.grisArtree)
                            .font(.custom("Inter18pt-Regular", size: 16))
                    }
                    .padding()

                    ZStack{
                        Rectangle()
                            .frame(width: 390, height: 80)
                            .foregroundStyle(.grisPArtree)
                        HStack{
                            Image("PPNotif3")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 60, height: 60)
                                .clipShape(Circle())
                                .overlay(
                                    Circle()
                                        .stroke(Color.grisArtree, lineWidth: 1)
                                )
                            VStack(alignment: .leading){
                                Text("Nicol.art")
                                    .foregroundStyle(.orangeArtree)
                                    .font(.custom("Inter18pt-Bold", size: 16))
                                Text("a commencé à vous suivre")
                                    .foregroundStyle(.grisArtree)
                                    .font(.custom("Inter18pt-Regular", size: 16))
                            }
                            Spacer()
                            Text("9:41")
                                .foregroundStyle(.grisArtree)
                                .font(.custom("Inter18pt-Regular", size: 16))
                        }
                        .padding(.horizontal)
                    }

                    ZStack{
                        Rectangle()
                            .frame(width: 390, height: 80)
                            .foregroundStyle(.grisPArtree)
                        HStack{
                            Image("PPNotif2")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 60, height: 60)
                                .clipShape(Circle())
                                .overlay(
                                    Circle()
                                        .stroke(Color.grisArtree, lineWidth: 1)
                                )
                            VStack(alignment: .leading){
                                Text("Stella")
                                    .foregroundStyle(.orangeArtree)
                                    .font(.custom("Inter18pt-Bold", size: 16))
                                Text("a commencé à vous suivre")
                                    .foregroundStyle(.grisArtree)
                                    .font(.custom("Inter18pt-Regular", size: 16))
                            }
                            Spacer()
                            Text("9:41")
                                .foregroundStyle(.grisArtree)
                                .font(.custom("Inter18pt-Regular", size: 16))                        }
                        .padding(.horizontal)
                    }
                    HStack{
                        Text("Contenu")
                            .foregroundStyle(.blancArtree)
                            .font(.custom("Inter18pt-Bold", size: 22))
                        Spacer()
                        Text("Il y a 16h")
                            .foregroundStyle(.grisArtree)
                            .font(.custom("Inter18pt-Regular", size: 16))
                    }
                    .padding()

                    ZStack{
                        Rectangle()
                            .frame(width: 390, height: 80)
                            .foregroundStyle(.grisPArtree)
                        HStack{
                            Image("PPRaouf")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 60, height: 60)
                                .clipShape(Circle())
                                .overlay(
                                    Circle()
                                        .stroke(Color.grisArtree, lineWidth: 1)
                                )
                            VStack(alignment: .leading){
                                Text("Sunny")
                                    .foregroundStyle(.orangeArtree)
                                    .font(.custom("Inter18pt-Bold", size: 16))
                                Text("a aimé votre publication")
                                    .foregroundStyle(.grisArtree)
                                    .font(.custom("Inter18pt-Regular", size: 16))
                            }
                            Spacer()
                            Text("9:41")
                                .foregroundStyle(.grisArtree)
                                .font(.custom("Inter18pt-Regular", size: 16))
                        }
                        .padding(.horizontal)
                    }

                    ZStack{
                        Rectangle()
                            .frame(width: 390, height: 80)
                            .foregroundStyle(.grisPArtree)
                        HStack{
                            Image("ppMarjo")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 60, height: 60)
                                .clipShape(Circle())
                                .overlay(
                                    Circle()
                                        .stroke(Color.grisArtree, lineWidth: 1)
                                )
                            VStack(alignment: .leading){
                                Text("Marjorie")
                                    .foregroundStyle(.orangeArtree)
                                    .font(.custom("Inter18pt-Bold", size: 16))
                                Text("a commenté votre publication")
                                    .foregroundStyle(.grisArtree)
                                    .font(.custom("Inter18pt-Regular", size: 16))
                            }
                            Spacer()
                            Text("9:41")
                                .foregroundStyle(.grisArtree)
                                .font(.custom("Inter18pt-Regular", size: 16))
                        }
                        .padding(.horizontal)
                    }

                    ZStack{
                        Rectangle()
                            .frame(width: 390, height: 80)
                            .foregroundStyle(.grisPArtree)
                        HStack{
                            Image("PPMahina")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 60, height: 60)
                                .clipShape(Circle())
                                .overlay(
                                    Circle()
                                        .stroke(Color.grisArtree, lineWidth: 1)
                                )
                            VStack(alignment: .leading){
                                Text("Mahina")
                                    .foregroundStyle(.orangeArtree)
                                    .font(.custom("Inter18pt-Bold", size: 16))
                                Text("a reposté votre publication")
                                    .foregroundStyle(.grisArtree)
                                    .font(.custom("Inter18pt-Regular", size: 16))
                            }
                            Spacer()
                            Text("9:41")
                                .foregroundStyle(.grisArtree)
                                .font(.custom("Inter18pt-Regular", size: 16))
                        }
                        .padding(.horizontal)
                    }
                }
            }
        }
    }
}
#Preview {
    NotifView()
}

