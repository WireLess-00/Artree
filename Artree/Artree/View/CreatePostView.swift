//
//  CreatePostView.swift
//  Artree
//
//  Created by Apprenant 85 on 07/10/2026.
//

import SwiftUI

struct CreatePostView: View {
    @State var texte = ""
    @State var tags = ""
    @State var lieu = ""
    @State var partage = "Tous"
    @State var media = "Photos"
    @Namespace var barre
    @Environment(\.dismiss) var dismiss

    var body: some View {
        ZStack {
            Color.bleuFArtree
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 12) {

                    HStack {
                        Text("Nouvelle publication")
                            .foregroundStyle(.blancArtree)
                            .font(.custom("DMSerifText-Regular", size: 22))
                        Spacer()
                        Button {
                            dismiss()
                        } label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(Color.orangeArtree)
                                    .stroke(Color.grisArtree, lineWidth: 1)
                                    .frame(width: 80, height: 32)
                                Text("Publier")
                                    .foregroundStyle(.blancArtree)
                                    .font(.custom("Inter18pt-SemiBold", size: 15))
                            }
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.top, 8)

                    HStack(spacing: 12) {
                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 56, height: 56)
                            .foregroundStyle(.grisArtree)

                        VStack(alignment: .leading, spacing: 6) {
                            HStack(spacing: 10) {
                                Text("Célia")
                                    .font(.custom("Inter18pt-SemiBold", size: 18))
                                    .foregroundStyle(.blancArtree)

                                Text("Créateur")
                                    .font(.custom("Inter18pt-Medium", size: 13))
                                    .foregroundStyle(.orangeArtree)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 4)
                                    .background(Color.white.opacity(0.9))
                                    .clipShape(Capsule())
                            }

                            HStack(spacing: 5) {
                                Text("Partager avec ·")
                                    .foregroundStyle(.grisArtree)
                                    .font(.custom("Inter18pt-Regular", size: 14))
                                Button {
                                    withAnimation {
                                        if partage == "Tous" {
                                            partage = "Abonnés"
                                        } else {
                                            partage = "Tous"
                                        }
                                    }
                                } label: {
                                    Text(partage)
                                        .foregroundStyle(.orangeArtree)
                                        .font(.custom("Inter18pt-SemiBold", size: 14))
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        Spacer()
                    }
                    ZStack(alignment: .topLeading) {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.grisPArtree)
                            .stroke(Color.grisArtree, lineWidth: 1)
                            .frame(height: 200)
                            .frame(maxWidth: .infinity)
                        TextEditor(text: $texte)
                            .scrollContentBackground(.hidden)
                            .foregroundStyle(.blancArtree)
                            .font(.custom("Inter18pt-Regular", size: 15))
                            .padding(.horizontal, 12)
                            .padding(.vertical, 12)
                            .frame(height: 200)
                        if texte.isEmpty {
                            Text("Exprimez-vous... partagez vos créations, votre regard, votre univers artistique.")
                                .foregroundStyle(.grisArtree)
                                .font(.custom("Inter18pt-Regular", size: 15))
                                .padding(.horizontal, 17)
                                .padding(.vertical, 20)
                                .allowsHitTesting(false)
                        }
                    }
                    HStack {
                        Text("MÉDIAS")
                            .foregroundStyle(.grisArtree)
                            .font(.custom("Inter18pt-SemiBold", size: 12))
                        Spacer()
                        Button {
                        } label: {
                            Text("+ Ajouter")
                                .foregroundStyle(.orangeArtree)
                                .font(.custom("Inter18pt-SemiBold", size: 14))
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.top, 4)

                    HStack(spacing: 28) {
                        Button {
                            withAnimation {
                                media = "Photos"
                            }
                        } label: {
                            Text("Photos")
                                .foregroundStyle(media == "Photos" ? Color.blancArtree : Color.grisArtree)
                                .font(.custom("Inter18pt-SemiBold", size: 14))
                                .padding(.bottom, 8)
                                .overlay(alignment: .bottom) {
                                    if media == "Photos" {
                                        Rectangle()
                                            .fill(Color.orangeArtree)
                                            .frame(height: 2)
                                            .matchedGeometryEffect(id: "barre", in: barre)
                                    }
                                }
                        }
                        .buttonStyle(.plain)
                        Button {
                            withAnimation {
                                media = "Reels"
                            }
                        } label: {
                            Text("Reels")
                                .foregroundStyle(media == "Reels" ? Color.blancArtree : Color.grisArtree)
                                .font(.custom("Inter18pt-SemiBold", size: 14))
                                .padding(.bottom, 8)
                                .overlay(alignment: .bottom) {
                                    if media == "Reels" {
                                        Rectangle()
                                            .fill(Color.orangeArtree)
                                            .frame(height: 2)
                                            .matchedGeometryEffect(id: "barre", in: barre)
                                    }
                                }
                        }
                        .buttonStyle(.plain)
                        Button {
                            withAnimation {
                                media = "Vidéo"
                            }
                        } label: {
                            Text("Vidéo")
                                .foregroundStyle(media == "Vidéo" ? Color.blancArtree : Color.grisArtree)
                                .font(.custom("Inter18pt-SemiBold", size: 14))
                                .padding(.bottom, 8)
                                .overlay(alignment: .bottom) {
                                    if media == "Vidéo" {
                                        Rectangle()
                                            .fill(Color.orangeArtree)
                                            .frame(height: 2)
                                            .matchedGeometryEffect(id: "barre", in: barre)
                                    }
                                }
                        }
                        .buttonStyle(.plain)
                        Spacer()
                    }
                    .overlay(alignment: .bottom) {
                        Rectangle()
                            .fill(Color.grisPArtree)
                            .frame(height: 1)
                    }
                    HStack(spacing: 12) {
                        Button {
                        } label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 20)
                                    .fill(Color.grisPArtree)
                                    .stroke(Color.grisArtree, lineWidth: 1)
                                    .frame(height: 172)
                                    .frame(maxWidth: .infinity)
                                Image(systemName: "camera")
                                    .font(.system(size: 22))
                                    .foregroundStyle(.blancArtree)
                            }
                        }
                        .buttonStyle(.plain)

                        VStack(spacing: 12) {
                            Button {
                            } label: {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 20)
                                        .fill(Color.grisPArtree)
                                        .stroke(Color.grisArtree, lineWidth: 1)
                                        .frame(height: 80)
                                        .frame(maxWidth: .infinity)
                                    Image(systemName: "camera")
                                        .font(.system(size: 22))
                                        .foregroundStyle(.blancArtree)
                                }
                            }
                            .buttonStyle(.plain)
                            Button {
                            } label: {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 20)
                                        .fill(Color.grisPArtree)
                                        .stroke(Color.grisArtree, lineWidth: 1)
                                        .frame(height: 80)
                                        .frame(maxWidth: .infinity)
                                    Image(systemName: "camera")
                                        .font(.system(size: 22))
                                        .foregroundStyle(.blancArtree)
                                }
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    Divider()
                        .frame(height: 1)
                        .overlay(Color.grisPArtree)

                    HStack(spacing: 12) {
                        Image(systemName: "tag")
                            .font(.system(size: 18))
                            .foregroundStyle(.grisArtree)
                            .frame(width: 24)
                        TextField("", text: $tags, prompt: Text("Ajouter des tags artistiques...").foregroundStyle(Color.grisArtree))
                            .foregroundStyle(.blancArtree)
                            .font(.custom("Inter18pt-Regular", size: 15))
                    }

                    Divider()
                        .frame(height: 1)
                        .overlay(Color.grisPArtree)

                    HStack(spacing: 12) {
                        Image(systemName: "location")
                            .font(.system(size: 18))
                            .foregroundStyle(.orangeArtree)
                            .frame(width: 24)
                        TextField("", text: $lieu, prompt: Text("Ajouter un lieu...").foregroundStyle(Color.grisArtree))
                            .foregroundStyle(.blancArtree)
                            .font(.custom("Inter18pt-Regular", size: 15))
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 24)
            }
            .scrollDismissesKeyboard(.interactively)
            .safeAreaInset(edge: .bottom) {
                ZStack {
                    RoundedRectangle(cornerRadius: 14)
                        .fill(Color.grisPArtree)
                        .stroke(Color.grisArtree, lineWidth: 1)
                        .frame(height: 56)
                        .frame(maxWidth: .infinity)
                    HStack(spacing: 22) {
                        Button {
                        } label: {
                            Image(systemName: "photo")
                                .foregroundStyle(.orangeArtree)
                        }
                        Button {
                        } label: {
                            Image(systemName: "doc.text.image")
                                .foregroundStyle(.grisArtree)
                        }
                        Button {
                        } label: {
                            Image(systemName: "mappin")
                                .foregroundStyle(.grisArtree)
                        }
                        Button {
                        } label: {
                            Image(systemName: "at")
                                .foregroundStyle(.grisArtree)
                        }
                        Button {
                        } label: {
                            Image(systemName: "textformat")
                                .foregroundStyle(.grisArtree)
                        }
                        Spacer()
                        Button {
                        } label: {
                            Image(systemName: "camera")
                                .foregroundStyle(.grisArtree)
                        }
                        Button {
                        } label: {
                            Image(systemName: "face.smiling")
                                .foregroundStyle(.grisArtree)
                        }
                    }
                    .font(.system(size: 20))
                    .padding(.horizontal, 20)
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 8)
            }
        }
    }
}

#Preview {
    CreatePostView()
}
