//
//  EditProfilView.swift
//  Artree
//
//  Created by Apprenant 85 on 07/10/2026.
//

import SwiftUI

struct EditProfilView: View {

    @Binding var user: User
    @State var copie = simpleUser
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            Color.bleuFArtree
            .ignoresSafeArea()

            VStack(spacing: 0) {

                HStack {
                    Text("Édit Profil")
                        .font(.custom("DMSerifText-Regular", size: 30))
                        .foregroundColor(.blancArtree)
                    Spacer()
                }
                .padding(.horizontal, 24)
                .padding(.top, 24)
                .padding(.bottom, 5)

                Rectangle()
                    .fill(Color.orangeArtree)
                    .frame(height: 1)

                ScrollView {
                    VStack(alignment: .leading) {

                        ZStack(alignment: .topTrailing) {
                            Rectangle()
                                .fill(Color.clear)
                                .frame(height: 110)
                                .overlay(
                                    Image("banner")
                                        .resizable()
                                        .scaledToFill()
                                )
                                .clipped()
                                .cornerRadius(16)

                            ZStack {
                                Rectangle()
                                    .fill(Color.black)
                                    .frame(width: 150, height: 28)
                                    .cornerRadius(14)
                                HStack {
                                    Image(systemName: "photo")
                                        .font(.system(size: 11))
                                        .foregroundColor(.blancArtree)
                                    Text("Modifier la bannière")
                                        .font(.custom("Inter18pt-SemiBold", size: 11))
                                        .foregroundColor(.blancArtree)
                                }
                            }
                            .padding(8)
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 14)

                        HStack {
                            ZStack(alignment: .bottom) {
                                Image("pp")
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 80, height: 80)
                                    .clipShape(Circle())

                                ZStack {
                                    Rectangle()
                                        .fill(Color.black)
                                        .frame(width: 86, height: 24)
                                        .cornerRadius(11)
                                    HStack {
                                        Image(systemName: "camera.fill")
                                            .font(.system(size: 10))
                                            .foregroundColor(.blancArtree)
                                        Text("Modifier")
                                            .font(.custom("Inter18pt-SemiBold", size: 10))
                                            .foregroundColor(.blancArtree)
                                    }
                                }
                                .padding(.bottom, 12)
                            }

                            VStack(alignment: .leading) {
                                Text(copie.nameInUse)
                                    .font(.custom("DMSerifText-Regular", size: 30))
                                    .foregroundColor(.blancArtree)
                                Text("@" + copie.username)
                                    .font(.custom("Inter18pt-Medium", size: 13))
                                    .foregroundColor(.grisArtree)
                                Text("Photo de profil")
                                    .font(.custom("Inter18pt-Medium", size: 11))
                                    .foregroundColor(.grisArtree)
                            }
                            Spacer()
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 8)

                        Rectangle()
                            .fill(Color.grisPclairArtree)
                            .frame(height: 1)
                            .padding(.horizontal, 16)
                            .padding(.top, 8)

                        HStack {
                            Text("Informations")
                                .font(.custom("DMSerifText-Regular", size: 22))
                                .foregroundColor(.blancArtree)
                            Spacer()
                            Text("Profil :")
                                .font(.custom("Inter18pt-Medium", size: 12))
                                .foregroundColor(.grisArtree)
                            if copie.isPrivate {
                                Text("Privé")
                                    .font(.custom("Inter18pt-SemiBold", size: 12))
                                    .foregroundColor(.red)
                            } else {
                                Text("Public")
                                    .font(.custom("Inter18pt-SemiBold", size: 12))
                                    .foregroundColor(.green)
                            }
                            Toggle("", isOn: $copie.isPrivate)
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 10)

                        HStack {
                            ZStack {
                                Rectangle()
                                    .fill(Color.grisPArtree)
                                    .frame(height: 58)
                                    .cornerRadius(14)
                                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.grisPclairArtree, lineWidth: 1))
                                HStack {
                                    VStack(alignment: .leading) {
                                        Text("NOM D'USAGE")
                                            .font(.custom("Inter18pt-SemiBold", size: 10))
                                            .foregroundColor(.grisArtree)
                                        TextField("Nom", text: $copie.nameInUse)
                                            .font(.custom("Inter18pt-Medium", size: 15))
                                            .foregroundColor(.blancArtree)
                                    }
                                    Spacer()
                                    ZStack {
                                        Circle()
                                            .fill(Color.grisPclairArtree)
                                            .frame(width: 30, height: 30)
                                        Image(systemName: "pencil")
                                            .font(.system(size: 12))
                                            .foregroundColor(.grisArtree)
                                    }
                                }
                                .padding(.horizontal, 12)
                            }

                            ZStack {
                                Rectangle()
                                    .fill(Color.grisPArtree)
                                    .frame(width: 130, height: 58)
                                    .cornerRadius(14)
                                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.grisPclairArtree, lineWidth: 1))
                                HStack {
                                    VStack(alignment: .leading) {
                                        Text("ÂGE")
                                            .font(.custom("Inter18pt-SemiBold", size: 10))
                                            .foregroundColor(.grisArtree)
                                        Text("\(copie.age)")
                                            .font(.custom("Inter18pt-Medium", size: 15))
                                            .foregroundColor(.blancArtree)
                                    }
                                    Spacer()
                                    Button {
                                        copie.age = copie.age - 1
                                    } label: {
                                        Image(systemName: "minus.circle")
                                            .font(.system(size: 18))
                                            .foregroundColor(.grisArtree)
                                    }
                                    Button {
                                        copie.age = copie.age + 1
                                    } label: {
                                        Image(systemName: "plus.circle")
                                            .font(.system(size: 18))
                                            .foregroundColor(.grisArtree)
                                    }
                                }
                                .padding(.horizontal, 12)
                            }
                            .frame(width: 130)
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 8)

                        ZStack {
                            Rectangle()
                                .fill(Color.grisPArtree)
                                .frame(height: 58)
                                .cornerRadius(14)
                                .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.grisPclairArtree, lineWidth: 1))
                            HStack {
                                VStack(alignment: .leading) {
                                    Text("NOM D'UTILISATEUR")
                                        .font(.custom("Inter18pt-SemiBold", size: 10))
                                        .foregroundColor(.grisArtree)
                                    TextField("Nom d'utilisateur", text: $copie.username)
                                        .font(.custom("Inter18pt-Medium", size: 15))
                                        .foregroundColor(.blancArtree)
                                }
                                Spacer()
                                ZStack {
                                    Circle()
                                        .fill(Color.grisPclairArtree)
                                        .frame(width: 30, height: 30)
                                    Image(systemName: "pencil")
                                        .font(.system(size: 12))
                                        .foregroundColor(.grisArtree)
                                }
                            }
                            .padding(.horizontal, 12)
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 8)

                        ZStack {
                            Rectangle()
                                .fill(Color.grisPArtree)
                                .frame(height: 58)
                                .cornerRadius(14)
                                .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.grisPclairArtree, lineWidth: 1))
                            HStack {
                                VStack(alignment: .leading) {
                                    Text("BIO")
                                        .font(.custom("Inter18pt-SemiBold", size: 10))
                                        .foregroundColor(.grisArtree)
                                    TextField("Bio", text: $copie.bio)
                                        .font(.custom("Inter18pt-Medium", size: 15))
                                        .foregroundColor(.blancArtree)
                                }
                                Spacer()
                                ZStack {
                                    Circle()
                                        .fill(Color.grisPclairArtree)
                                        .frame(width: 30, height: 30)
                                    Image(systemName: "pencil")
                                        .font(.system(size: 12))
                                        .foregroundColor(.grisArtree)
                                }
                            }
                            .padding(.horizontal, 12)
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 8)

                        ZStack {
                            Rectangle()
                                .fill(Color.grisPArtree)
                                .frame(height: 58)
                                .cornerRadius(14)
                                .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.grisPclairArtree, lineWidth: 1))
                            HStack {
                                VStack(alignment: .leading) {
                                    Text("LOCALISATION")
                                        .font(.custom("Inter18pt-SemiBold", size: 10))
                                        .foregroundColor(.grisArtree)
                                    TextField("Ville", text: $copie.localisationUser)
                                        .font(.custom("Inter18pt-Medium", size: 15))
                                        .foregroundColor(.blancArtree)
                                }
                                Spacer()
                                ZStack {
                                    Circle()
                                        .fill(Color.grisPclairArtree)
                                        .frame(width: 30, height: 30)
                                    Image(systemName: "mappin")
                                        .font(.system(size: 13))
                                        .foregroundColor(.grisArtree)
                                }
                            }
                            .padding(.horizontal, 12)
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 8)

                        Rectangle()
                            .fill(Color.grisPclairArtree)
                            .frame(height: 1)
                            .padding(.horizontal, 16)
                            .padding(.top, 14)

                        HStack {
                            Text("Les arts qui m'intéressent")
                                .font(.custom("DMSerifText-Regular", size: 22))
                                .foregroundColor(.blancArtree)
                            Spacer()
                            Text("Modifier")
                                .font(.custom("Inter18pt-SemiBold", size: 13))
                                .foregroundColor(.orangeArtree)
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 10)

                        HStack {
                            ZStack {
                                Rectangle()
                                    .fill(Color.grisPArtree)
                                    .frame(height: 58)
                                    .cornerRadius(14)
                                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.grisPclairArtree, lineWidth: 1))
                                VStack(alignment: .leading) {
                                    Text("INTÉRÊT 1")
                                        .font(.custom("Inter18pt-SemiBold", size: 10))
                                        .foregroundColor(.grisArtree)
                                    TextField("Intérêt 1", text: $copie.interests[0])
                                        .font(.custom("Inter18pt-Medium", size: 15))
                                        .foregroundColor(.blancArtree)
                                }
                                .padding(.horizontal, 12)
                            }
                            ZStack {
                                Rectangle()
                                    .fill(Color.grisPArtree)
                                    .frame(height: 58)
                                    .cornerRadius(14)
                                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.grisPclairArtree, lineWidth: 1))
                                VStack(alignment: .leading) {
                                    Text("INTÉRÊT 2")
                                        .font(.custom("Inter18pt-SemiBold", size: 10))
                                        .foregroundColor(.grisArtree)
                                    TextField("Intérêt 2", text: $copie.interests[1])
                                        .font(.custom("Inter18pt-Medium", size: 15))
                                        .foregroundColor(.blancArtree)
                                }
                                .padding(.horizontal, 12)
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 8)

                        Text("Mes disciplines")
                            .font(.custom("DMSerifText-Regular", size: 22))
                            .foregroundColor(.blancArtree)
                            .padding(.horizontal, 16)
                            .padding(.top, 14)

                        HStack {
                            ZStack {
                                Rectangle()
                                    .fill(Color.grisPArtree)
                                    .frame(height: 58)
                                    .cornerRadius(14)
                                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.grisPclairArtree, lineWidth: 1))
                                VStack(alignment: .leading) {
                                    Text("DISCIPLINE 1")
                                        .font(.custom("Inter18pt-SemiBold", size: 10))
                                        .foregroundColor(.grisArtree)
                                    TextField("Discipline", text: $copie.artSkills[0].discipline)
                                        .font(.custom("Inter18pt-Medium", size: 15))
                                        .foregroundColor(.blancArtree)
                                }
                                .padding(.horizontal, 12)
                            }
                            ZStack {
                                Rectangle()
                                    .fill(Color.grisPArtree)
                                    .frame(height: 58)
                                    .cornerRadius(14)
                                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.grisPclairArtree, lineWidth: 1))
                                VStack(alignment: .leading) {
                                    Text("NIVEAU 1")
                                        .font(.custom("Inter18pt-SemiBold", size: 10))
                                        .foregroundColor(.grisArtree)
                                    TextField("Niveau", text: $copie.artSkills[0].experience)
                                        .font(.custom("Inter18pt-Medium", size: 15))
                                        .foregroundColor(.blancArtree)
                                }
                                .padding(.horizontal, 12)
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 8)

                        HStack {
                            ZStack {
                                Rectangle()
                                    .fill(Color.grisPArtree)
                                    .frame(height: 58)
                                    .cornerRadius(14)
                                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.grisPclairArtree, lineWidth: 1))
                                VStack(alignment: .leading) {
                                    Text("DISCIPLINE 2")
                                        .font(.custom("Inter18pt-SemiBold", size: 10))
                                        .foregroundColor(.grisArtree)
                                    TextField("Discipline", text: $copie.artSkills[1].discipline)
                                        .font(.custom("Inter18pt-Medium", size: 15))
                                        .foregroundColor(.blancArtree)
                                }
                                .padding(.horizontal, 12)
                            }
                            ZStack {
                                Rectangle()
                                    .fill(Color.grisPArtree)
                                    .frame(height: 58)
                                    .cornerRadius(14)
                                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.grisPclairArtree, lineWidth: 1))
                                VStack(alignment: .leading) {
                                    Text("NIVEAU 2")
                                        .font(.custom("Inter18pt-SemiBold", size: 10))
                                        .foregroundColor(.grisArtree)
                                    TextField("Niveau", text: $copie.artSkills[1].experience)
                                        .font(.custom("Inter18pt-Medium", size: 15))
                                        .foregroundColor(.blancArtree)
                                }
                                .padding(.horizontal, 12)
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 8)

                        Rectangle()
                            .fill(Color.clear)
                            .frame(height: 110)
                    }
                }
            }

            VStack {
                Spacer()
                ZStack {
                    Rectangle()
                        .fill(Color.bleuFArtree)
                        .frame(height: 84)

                    HStack {
                        Button {
                            dismiss()
                        } label: {
                            ZStack {
                                Rectangle()
                                    .fill(Color.grisPArtree)
                                    .frame(height: 52)
                                    .cornerRadius(16)
                                Text("Annuler")
                                    .font(.custom("Inter18pt-SemiBold", size: 16))
                                    .foregroundColor(.grisArtree)
                            }
                        }

                        Button {
                            user = copie
                            dismiss()
                        } label: {
                            ZStack {
                                Rectangle()
                                    .fill(Color.orangeArtree)
                                    .frame(height: 52)
                                    .cornerRadius(16)
                                HStack {
                                    Image(systemName: "checkmark")
                                        .font(.system(size: 14))
                                        .foregroundColor(.blancArtree)
                                    Text("Enregistrer")
                                        .font(.custom("Inter18pt-SemiBold", size: 16))
                                        .foregroundColor(.blancArtree)
                                }
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                }
            }
        }
        .onAppear {
            copie = user
        }
    }
}

#Preview {
    EditProfilView(user: .constant(simpleUser))
}
