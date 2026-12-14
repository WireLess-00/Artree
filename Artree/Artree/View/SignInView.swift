//
//  SignInView.swift
//  Artree
//
//  Created by Apprenant 85 on 07/10/2026.
//

import SwiftUI

struct SignInView: View {
    @State private var username1Text: String = ""
    @State private var password1Text: String = ""
    @Binding var isLoggedIn: Bool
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
                    
                    Text("Artree")
                        .font(.custom("DMSerifText-Regular", size: 32))
                        .foregroundStyle(.blancArtree)
                    
                    Text("L'art, Ensemble")
                        .font(.custom("Inter18pt-Regular", size: 18))
                        .foregroundStyle(.grisArtree)
                        .opacity(0.65)
                    
                    VStack (alignment: .leading, spacing: 4){
                        Text("NOM D’UTILISATEUR")
                            .font(.custom("Inter18pt-SemiBold", size: 15))
                            .foregroundStyle(.grisArtree)
                            .padding(.top, 10)
                        ZStack {
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.grisPArtree)
                                .stroke(Color.grisPclairArtree, lineWidth: 1)
                                .frame(width: 300, height: 40)
                            
                            TextField("", text: $username1Text)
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
                        ZStack {
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.grisPArtree)
                                .stroke(Color.grisPclairArtree, lineWidth: 1)
                                .frame(width: 300, height: 40)
                            
                            SecureField("", text: $password1Text)
                            .font(.custom("Inter18pt-Regular", size: 16))
                            .foregroundStyle(.blancArtree)
                            .accentColor(.orangeArtree)
                            .padding()
                        }
                        .frame(width: 300, height: 40)
                    }
                    Button {
                        isLoggedIn = true
                    } label: {
                        ZStack {
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.orangeArtree)
                                .frame(width: 300, height: 55)
                                                
                            Text("Se connecter")
                                .font(.custom("Inter18pt-SemiBold", size: 20))
                                .foregroundStyle(.bleuFArtree)
                                            }
                                            .padding(.top, 20)
                                        }
                    
                    NavigationLink {
                        SignUpView()
                    } label: {
                        Text("Mot de passe oublié ?")
                            .font(.custom("Inter18pt-SemiBold", size: 18))
                            .foregroundStyle(.grisArtree)
                            .opacity(0.65)
                            .padding(2)
                    }
                    
                    NavigationLink {
                        SignUpView()
                    } label: {
                    ZStack {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.bleuFArtree)
                            .stroke(Color.orangeArtree, lineWidth: 1)
                            .frame(width: 300, height: 55)
                            .padding(.top, 20)
                        
                        Text("Créer un compte")
                            .font(.custom("Inter18pt-SemiBold", size: 20))
                            .foregroundStyle(.orangeArtree)
                            .padding(.top, 20)
                        }
                    }
                }
            }
            .toolbar(.hidden, for: .navigationBar)
        }
    }
}
#Preview {
    @Previewable @State var isLoggedIn = false
    SignInView(isLoggedIn: $isLoggedIn)
}
