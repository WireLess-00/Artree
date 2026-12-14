//
//  SettingsView.swift
//  Artree
//
//  Created by Apprenant 85 on 07/10/2026.
//

import SwiftUI

struct SettingsView: View{
    @State private var showSignIn = false
    @State private var isLoggedIn = false

    var body: some View {

            ZStack{
                Color.bleuFArtree
                    .ignoresSafeArea()
                ScrollView{
                VStack{
                    Text("Paramètres")
                        .font(.custom("DMSerifText-Regular", size: 30))
                        .foregroundStyle(.blancArtree)
                    Spacer()
                    Divider()
                        .frame(height: 1)
                        .overlay(Color.orangeArtree)
                        .padding(.horizontal, -20)
                ZStack{
                    Rectangle()
                        .frame(width: 370,height:85)
                        .cornerRadius(13)
                        .foregroundStyle(.grisPArtree)

                    HStack{
                        Image("pp")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 55, height: 55)
                            .clipShape(Circle())

                        VStack{
                            HStack{
                            Text("Mon Profil")
                                .foregroundStyle(.blancArtree)
                                .bold()
                                .frame(height:20)
                                .font(.custom("Inter18pt-Regular", size: 18))
                            Spacer()
                                    .frame(width: 180)
                            }
                            HStack{
                            Text("@utilisateur - Voir le profil")
                                .foregroundStyle(.grisArtree)
                                .bold()
                                .font(.custom("Inter18pt-Regular", size: 18))
                            Spacer()
                                    .frame(width: 52)
                            }
                                    }
                                }
                            }
                    VStack{
                    ZStack{
                        Rectangle()
                            .frame(width: 370,height:290)
                            .cornerRadius(13)
                            .foregroundStyle(.grisPArtree)
                        VStack{
                            HStack{
                            Text("IDENTITÉ & CONFIDENTIALITÉ")
                                .foregroundStyle(.grisArtree)
                                .bold()
                                .font(.custom("Inter18pt-Regular", size: 14))
                            Spacer()
                                .frame(width:132)
                            }
                            HStack{
                                ZStack{
                                Rectangle()
                                    .frame(width: 30,height:30)
                                    .cornerRadius(10)
                                    .foregroundStyle(.bleuFArtree)
                                    .opacity(0.5)
                                Image(systemName: "person")
                                    .foregroundStyle(.orangeArtree)
                                    .bold()
                                }
                                Text("Paramètre Identité et confidentialité")
                                    .foregroundStyle(.blancArtree)
                                    .font(.custom("Inter18pt-Regular", size: 14))
                                Spacer()
                                    .frame(width:82)
                            }
                            Rectangle()
                                .frame(width:370,height:1)
                                .foregroundStyle(.grisArtree)
                            HStack{
                                ZStack{
                                Rectangle()
                                    .frame(width: 30,height:30)
                                    .cornerRadius(10)
                                    .foregroundStyle(.bleuFArtree)
                                    .opacity(0.5)
                                Image(systemName: "person.2")
                                    .foregroundStyle(.grisArtree)
                                    .bold()
                                }
                                Text("Espace Comptes")
                                    .foregroundStyle(.blancArtree)
                                    .font(.custom("Inter18pt-Regular", size: 14))
                                Spacer()
                                    .frame(width:205)
                            }
                            Rectangle()
                                .frame(width:370,height:1)
                                .foregroundStyle(.grisArtree)
                            HStack{
                                ZStack{
                                Rectangle()
                                    .frame(width: 30,height:30)
                                    .cornerRadius(10)
                                    .foregroundStyle(.bleuFArtree)
                                    .opacity(0.5)
                                Image(systemName: "lock")
                                    .foregroundStyle(.grisArtree)
                                    .bold()
                                }
                                Text("Confidentialité et Sécurité")
                                    .foregroundStyle(.blancArtree)
                                    .font(.custom("Inter18pt-Regular", size: 14))
                                Spacer()
                                    .frame(width:147)
                            }
                            Rectangle()
                                .frame(width:370,height:1)
                                .foregroundStyle(.grisArtree)
                            HStack{
                                ZStack{
                                Rectangle()
                                    .frame(width: 30,height:30)
                                    .cornerRadius(10)
                                    .foregroundStyle(.bleuFArtree)
                                    .opacity(0.5)
                                Image(systemName: "shield")
                                    .foregroundStyle(.grisArtree)
                                    .bold()
                                }
                                Text("Blocage et Restriction")
                                    .foregroundStyle(.blancArtree)
                                    .font(.custom("Inter18pt-Regular", size: 14))
                                Spacer()
                                    .frame(width:173)
                            }
                            Rectangle()
                                .frame(width:370,height:1)
                                .foregroundStyle(.grisArtree)
                            HStack{
                                ZStack{
                                Rectangle()
                                    .frame(width: 30,height:30)
                                    .cornerRadius(10)
                                    .foregroundStyle(.bleuFArtree)
                                    .opacity(0.5)
                                Image(systemName: "questionmark.circle")
                                    .foregroundStyle(.grisArtree)
                                    .bold()
                                }
                                Text("Aide et Assistance")
                                    .foregroundStyle(.blancArtree)
                                    .font(.custom("Inter18pt-Regular", size: 14))
                                Spacer()
                                    .frame(width:197)
                            }
                            Rectangle()
                                .frame(width:370,height:1)
                                .foregroundStyle(.grisArtree)
                            HStack{
                                ZStack{
                                Rectangle()
                                    .frame(width: 30,height:30)
                                    .cornerRadius(10)
                                    .foregroundStyle(.bleuFArtree)
                                    .opacity(0.5)
                                Image(systemName: "trash")
                                    .foregroundStyle(.grisArtree)
                                    .bold()
                                }
                                Text("Vider le cache")
                                    .foregroundStyle(.blancArtree)
                                    .font(.custom("Inter18pt-Regular", size: 14))
                                Spacer()
                                    .frame(width:225)
                                }
                            }
                        }
                    }
                    VStack{
                    ZStack{
                        Rectangle()
                            .frame(width: 370,height:250)
                            .cornerRadius(13)
                            .foregroundStyle(.grisPArtree)
                        VStack{
                            HStack{
                            Text("APPLICATION")
                                .foregroundStyle(.grisArtree)
                                .bold()
                                .font(.custom("Inter18pt-Regular", size: 14))
                            Spacer()
                                .frame(width:250)
                            }
                            HStack{
                                ZStack{
                                Rectangle()
                                    .frame(width: 30,height:30)
                                    .cornerRadius(10)
                                    .foregroundStyle(.bleuFArtree)
                                    .opacity(0.5)
                                Image(systemName: "gearshape")
                                    .foregroundStyle(.orangeArtree)
                                    .bold()
                                }
                                Text("Paramètre Application")
                                    .foregroundStyle(.blancArtree)
                                    .font(.custom("Inter18pt-Regular", size: 14))
                                Spacer()
                                    .frame(width:175)
                            }
                            Rectangle()
                                .frame(width:370,height:1)
                                .foregroundStyle(.grisArtree)
                                
                            HStack{
                                ZStack{
                                Rectangle()
                                    .frame(width: 30,height:30)
                                    .cornerRadius(10)
                                    .foregroundStyle(.bleuFArtree)
                                    .opacity(0.5)
                                Image(systemName: "slider.vertical.3")
                                    .foregroundStyle(.grisArtree)
                                    .bold()
                                }
                                Text("Préférence")
                                    .foregroundStyle(.blancArtree)
                                    .font(.custom("Inter18pt-Regular", size: 14))
                                Spacer()
                                    .frame(width:247)
                            }
                            Rectangle()
                                .frame(width:370,height:1)
                                .foregroundStyle(.grisArtree)
                            HStack{
                                ZStack{
                                Rectangle()
                                    .frame(width: 30,height:30)
                                    .cornerRadius(10)
                                    .foregroundStyle(.bleuFArtree)
                                    .opacity(0.5)
                                Image(systemName: "waveform.path.ecg")
                                    .foregroundStyle(.grisArtree)
                                    .bold()
                                }
                                Text("Vos Activités et Interactions")
                                    .foregroundStyle(.blancArtree)
                                    .font(.custom("Inter18pt-Regular", size: 14))
                                Spacer()
                                    .frame(width:137)
                            }
                            Rectangle()
                                .frame(width:370,height:1)
                                .foregroundStyle(.grisArtree)
                            HStack{
                                ZStack{
                                Rectangle()
                                    .frame(width: 30,height:30)
                                    .cornerRadius(10)
                                    .foregroundStyle(.bleuFArtree)
                                    .opacity(0.5)
                                Image(systemName: "info.circle")
                                    .foregroundStyle(.grisArtree)
                                    .bold()
                                }
                                Text("À Propos")
                                    .foregroundStyle(.blancArtree)
                                    .font(.custom("Inter18pt-Regular", size: 14))
                                Spacer()
                                    .frame(width:257)
                            }
                            Rectangle()
                                .frame(width:370,height:1)
                                .foregroundStyle(.grisArtree)
                            HStack{
                                ZStack{
                                Rectangle()
                                    .frame(width: 30,height:30)
                                    .cornerRadius(10)
                                    .foregroundStyle(.bleuFArtree)
                                    .opacity(0.5)
                                Image(systemName: "text.document")
                                    .foregroundStyle(.grisArtree)
                                    .bold()
                                }
                                Text("Condition Général")
                                    .foregroundStyle(.blancArtree)
                                    .font(.custom("Inter18pt-Regular", size: 14))
                                Spacer()
                                    .frame(width:197)
                            }
                        }
                    }
                        Button(action: {
                            isLoggedIn = false
                            showSignIn = true
                        }) {
                            ZStack{
                                Rectangle()
                                    .frame(width:370,height:40)
                                    .cornerRadius(13)
                                    .foregroundStyle(.grisPArtree)
                                HStack{
                                    Text("Ajouter / Changer de compte")
                                        .foregroundStyle(.orangeArtree)
                                        .font(.custom("Inter18pt-Regular", size: 17))
                                    Spacer()
                                        .frame(width:100)
                                    Image(systemName: "ipad.and.arrow.forward")
                                        .foregroundStyle(.orangeArtree)
                                }
                            }
                        }
                        Button(action: {
                            isLoggedIn = false
                            showSignIn = true
                        }) {
                            ZStack{
                                Rectangle()
                                    .frame(width:370,height:45)
                                    .cornerRadius(13)
                                    .foregroundStyle(.grisPArtree)
                                HStack{
                                    Text("SUPPRIMER LE COMPTE")
                                        .foregroundStyle(.orangeArtree)
                                        .bold()
                                        .font(.custom("Inter18pt-Regular", size: 17))
                                    Spacer()
                                        .frame(width:120)
                                    Image(systemName: "x.circle")
                                        .foregroundStyle(.orangeArtree)
                                }
                            }
                        }
                    }
                    }
                .padding()
                }
            }
            .fullScreenCover(isPresented: $showSignIn) {
                SignInView(isLoggedIn: $isLoggedIn)
            }
            .onChange(of: isLoggedIn) {
                showSignIn = false
            }
        }
}
    #Preview {
        SettingsView()
    }
