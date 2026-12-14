//
//  SignUpView.swift
//  Artree
//
//  Created by Apprenant 85 on 07/10/2026.
//

import SwiftUI

struct SignUpView: View {
    @State private var usernameText: String = ""
    @State private var emailText: String = ""
    @State private var passwordText: String = ""
    @State private var confirmPasswordText: String = ""
    @State var iconeCheck: String = ""
    var body: some View {
        NavigationStack {
            ZStack {
                Color.bleuFArtree
                .ignoresSafeArea()
                    VStack {
                        Image("logoArtree")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 200, height: 200)
                            .accessibilityLabel(Text("Logo d'Artree"))
                            .padding(.bottom, -40)
                        
                        Text("Créer un compte")
                            .font(.custom("DMSerifText-Regular", size: 32))
                            .foregroundStyle(.blancArtree)
                        
                        Text("Veuillez remplir les informations ci-dessous.")
                            .font(.custom("Inter18pt-Regular", size: 16))
                            .foregroundStyle(.grisArtree)
                            .opacity(0.65)
                        
                    VStack (alignment: .leading, spacing: 4){
                        Text("NOM D’UTILISATEUR")
                            .font(.custom("Inter18pt-SemiBold", size: 15))
                            .foregroundStyle(.grisArtree)
                            .padding(.top, 12)
                        ZStack {
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.grisPArtree)
                                .stroke(Color.grisPclairArtree, lineWidth: 1)
                                .frame(width: 300, height: 40)
        
                            TextField("", text: $usernameText, prompt:
                                Text("Choisissez votre Nom d'utilisateur")
                                    .foregroundStyle(.grisArtree.opacity(0.2)))
                            .font(.custom("Inter18pt-Regular", size: 16))
                            .foregroundStyle(.blancArtree)
                            .accentColor(.orangeArtree)
                            .padding()
                            }
                        .frame(width: 300, height: 40)
                        }
                        
                        VStack (alignment: .leading, spacing: 4){
                            Text("EMAIL")
                                .font(.custom("Inter18pt-SemiBold", size: 15))
                                .foregroundStyle(.grisArtree)
                                .padding(.top, 12)
                            ZStack{
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.grisPArtree)
                                    .stroke(Color.grisPclairArtree, lineWidth: 1)
                                    .frame(width: 300, height: 40)
                                
                                TextField("", text: $emailText, prompt:
                                    Text("Votre Email ...")
                                        .foregroundStyle(.grisArtree.opacity(0.2)))
                                .font(.custom("Inter18pt-Regular", size: 16))
                                .foregroundStyle(.blancArtree)
                                .accentColor(.orangeArtree)
                                .padding()
                                }
                            .frame(width: 300, height: 40)
                            }
                        
                        VStack (alignment: .leading, spacing: 4){
                            Text("MOT DE PASSE")
                                .font(.custom("Inter18pt-SemiBold", size: 15))
                                .foregroundStyle(.grisArtree)
                                .padding(.top, 12)
                            ZStack{
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.grisPArtree)
                                    .stroke(Color.grisPclairArtree, lineWidth: 1)
                                    .frame(width: 300, height: 40)
                                
                                SecureField("", text: $passwordText, prompt:
                                    Text("Choisissez votre Mot de passe")
                                        .foregroundStyle(.grisArtree.opacity(0.2)))
                                .font(.custom("Inter18pt-Regular", size: 16))
                                .foregroundStyle(.blancArtree)
                                .accentColor(.orangeArtree)
                                .padding()
                            }
                            .frame(width: 300, height: 40)
                        }
                        VStack (alignment: .leading, spacing: 4){
                            Text("CONFIRMER LE MOT DE PASSE")
                                .font(.custom("Inter18pt-SemiBold", size: 15))
                                .foregroundStyle(.grisArtree)
                                .padding(.top, 12)
                            ZStack{
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.grisPArtree)
                                    .stroke(Color.grisPclairArtree, lineWidth: 1)
                                    .frame(width: 300, height: 40)
                                
                                SecureField("", text: $confirmPasswordText, prompt:
                                    Text("Confirmer votre Mot de passe")
                                        .foregroundStyle(.grisArtree.opacity(0.2)))
                                .font(.custom("Inter18pt-Regular", size: 16))
                                .foregroundStyle(.blancArtree)
                                .accentColor(.orangeArtree)
                                .padding()
                            }
                            .frame(width: 300, height: 40)
                        }
                        HStack (spacing: 1){
                            Button{
                                iconeCheck = (iconeCheck == "checkmark" ? "" : "checkmark")
                            } label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 5)
                                    .fill(Color.grisPArtree)
                                    .stroke(Color.grisPclairArtree, lineWidth: 1)
                                    .frame(width: 20, height: 20)
                                
                                Image(systemName: iconeCheck)
                                    .font(.system(size: 12, weight: .bold))
                                    .foregroundStyle(.orangeArtree)
                            }
                                    .frame(width: 20, height: 20)
                                }

                        Text("J'accepte les conditions d'utilisation")
                            .font(.custom("Inter18pt-SemiBold", size: 16))
                            .foregroundStyle(.grisArtree)
                            .opacity(0.65)
                            .padding(10)
                        }
                        
                        NavigationLink {
                            EventMapsView()
                        } label: {
                        ZStack {
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.orangeArtree)
                                .frame(width: 300, height: 55)
                                .padding(.top, 8)
                            
                            Text("S'inscrire")
                                .font(.custom("Inter18pt-SemiBold", size: 20))
                                .foregroundStyle(.bleuFArtree)
                                .padding(.top, 8)
                            }
                        }
                    }
                }
                .toolbar(.hidden, for: .navigationBar)
        }
    }
}

#Preview {
    SignUpView()
}
