//
//  CreateEventView.swift
//  Artree
//
//  Created by Apprenant 85 on 07/10/2026.
//

import SwiftUI

struct CreateEventView: View {
    @State var places = 50
    @State var categorie = "Art"
    @State var prix = "Gratuit"
    @State private var eventdate = Date()
    @State var nom = ""
    @State var lieu = ""
    @Environment(\.dismiss) var dismiss

    var body: some View {
        ZStack {
            Color.bleuFArtree
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 8) {

                    HStack {
                        Text("Créer un événement")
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
                    .padding(.bottom, 8)
                    
                    Button {
                    } label: {
                        ZStack {
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color.grisPArtree)
                                .stroke(Color.grisArtree, lineWidth: 1)
                                .frame(height: 175)
                                .frame(maxWidth: .infinity)
                            VStack(spacing: 8) {
                                Image(systemName: "photo.badge.plus")
                                    .font(.system(size: 36))
                                    .foregroundStyle(.grisArtree)
                                Text("Ajouter une photo de couverture")
                                    .foregroundStyle(.grisArtree)
                                    .font(.custom("Inter18pt-Regular", size: 14))
                            }
                        }
                    }
                    .buttonStyle(.plain)
                    .padding(.bottom, 8)

                    Text("INFORMATIONS")
                        .foregroundStyle(.grisArtree)
                        .font(.custom("Inter18pt-SemiBold", size: 12))
                        .padding(.bottom, 4)

                    Text("Nom de l'événement")
                        .foregroundStyle(.grisArtree)
                        .font(.custom("Inter18pt-Regular", size: 14))
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.grisPArtree)
                            .stroke(Color.grisArtree, lineWidth: 1)
                            .frame(height: 50)
                            .frame(maxWidth: .infinity)
                        HStack(spacing: 10) {
                            Image(systemName: "text.pad.header")
                                .font(.system(size: 18))
                                .foregroundStyle(.orangeArtree)
                                .frame(width: 24)
                            TextField("", text: $nom, prompt: Text("Ex : Vernissage de printemps").foregroundStyle(.grisArtree))
                                .foregroundStyle(.blancArtree)
                                .font(.custom("Inter18pt-Regular", size: 15))
                        }
                        .padding(.leading, 14)
                    }

                    Divider()
                        .frame(height: 1)
                        .overlay(Color.grisPArtree)
                        .padding(.vertical, 8)

                    HStack {
                        Text("Date et heure")
                            .foregroundStyle(.grisArtree)
                            .font(.custom("Inter18pt-Regular", size: 14))
                        Spacer()
                        DatePicker("", selection: $eventdate, displayedComponents: [.date, .hourAndMinute])
                            .labelsHidden()
                            .tint(Color.orangeArtree)
                            .colorScheme(.dark)
                    }
                    .padding(8)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.grisPArtree)
                            .stroke(Color.grisArtree, lineWidth: 1)
                    )

                    Text("Lieu")
                        .foregroundStyle(.grisArtree)
                        .font(.custom("Inter18pt-Regular", size: 14))
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.grisPArtree)
                            .stroke(Color.grisArtree, lineWidth: 1)
                            .frame(height: 50)
                            .frame(maxWidth: .infinity)
                        HStack(spacing: 10) {
                            Image(systemName: "mappin.and.ellipse")
                                .font(.system(size: 18))
                                .foregroundStyle(.orangeArtree)
                                .frame(width: 24)
                            TextField("", text: $lieu, prompt: Text("1 Imp. Marcel Chalard, 31100 Toulouse").foregroundStyle(.grisArtree))
                                .foregroundStyle(.blancArtree)
                                .font(.custom("Inter18pt-Regular", size: 15))
                        }
                        .padding(.leading, 14)
                    }

                    Divider()
                        .frame(height: 1)
                        .overlay(Color.grisPArtree)
                        .padding(.vertical, 8)

                    Text("Catégorie")
                        .foregroundStyle(.grisArtree)
                        .font(.custom("Inter18pt-Regular", size: 14))
                    HStack(spacing: 8) {
                        Button {
                            withAnimation {
                                categorie = "Art"
                            }
                        } label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 18)
                                    .fill(categorie == "Art" ? Color.orangeArtree : Color.grisPArtree)
                                    .stroke(Color.grisArtree, lineWidth: 1)
                                    .frame(width: 70, height: 36)
                                Text("Art")
                                    .foregroundStyle(categorie == "Art" ? Color.blancArtree : Color.grisArtree)
                                    .font(.custom("Inter18pt-SemiBold", size: 14))
                            }
                        }
                        .buttonStyle(.plain)
                        Button {
                            withAnimation {
                                categorie = "Musique"
                            }
                        } label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 18)
                                    .fill(categorie == "Musique" ? Color.orangeArtree : Color.grisPArtree)
                                    .stroke(Color.grisArtree, lineWidth: 1)
                                    .frame(width: 88, height: 36)
                                Text("Musique")
                                    .foregroundStyle(categorie == "Musique" ? Color.blancArtree : Color.grisArtree)
                                    .font(.custom("Inter18pt-SemiBold", size: 14))
                            }
                        }
                        .buttonStyle(.plain)
                        Button {
                            withAnimation {
                                categorie = "Atelier"
                            }
                        } label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 18)
                                    .fill(categorie == "Atelier" ? Color.orangeArtree : Color.grisPArtree)
                                    .stroke(Color.grisArtree, lineWidth: 1)
                                    .frame(width: 80, height: 36)
                                Text("Atelier")
                                    .foregroundStyle(categorie == "Atelier" ? Color.blancArtree : Color.grisArtree)
                                    .font(.custom("Inter18pt-SemiBold", size: 14))
                            }
                        }
                        .buttonStyle(.plain)
                        Button {
                            withAnimation {
                                categorie = "Sport"
                            }
                        } label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 18)
                                    .fill(categorie == "Sport" ? Color.orangeArtree : Color.grisPArtree)
                                    .stroke(Color.grisArtree, lineWidth: 1)
                                    .frame(width: 74, height: 36)
                                Text("Sport")
                                    .foregroundStyle(categorie == "Sport" ? Color.blancArtree : Color.grisArtree)
                                    .font(.custom("Inter18pt-SemiBold", size: 14))
                            }
                        }
                        .buttonStyle(.plain)
                        Spacer()
                    }

                    Divider()
                        .frame(height: 1)
                        .overlay(Color.grisPArtree)
                        .padding(.vertical, 8)

                    Text("CAPACITÉ & PRIX")
                        .foregroundStyle(.grisArtree)
                        .font(.custom("Inter18pt-SemiBold", size: 12))
                        .padding(.bottom, 4)

                    HStack(spacing: 8) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Nombre de places")
                                .foregroundStyle(.blancArtree)
                                .font(.custom("Inter18pt-SemiBold", size: 16))
                            Text("Capacité maximale")
                                .foregroundStyle(.grisArtree)
                                .font(.custom("Inter18pt-Regular", size: 13))
                        }
                        Spacer()
                        Button {
                            if places > 0 {
                                places -= 1
                            }
                        } label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(Color.grisPArtree)
                                    .stroke(Color.grisArtree, lineWidth: 1)
                                    .frame(width: 36, height: 36)
                                Image(systemName: "minus")
                                    .foregroundStyle(.orangeArtree)
                            }
                        }
                        .buttonStyle(.plain)
                        ZStack {
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color.grisPArtree)
                                .stroke(Color.grisArtree, lineWidth: 1)
                                .frame(width: 60, height: 36)
                            Text("\(places)")
                                .foregroundStyle(.blancArtree)
                                .font(.custom("Inter18pt-SemiBold", size: 16))
                        }
                        Button {
                            places += 1
                        } label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(Color.grisPArtree)
                                    .stroke(Color.grisArtree, lineWidth: 1)
                                    .frame(width: 36, height: 36)
                                Image(systemName: "plus")
                                    .foregroundStyle(.orangeArtree)
                            }
                        }
                        .buttonStyle(.plain)
                    }

                    Divider()
                        .frame(height: 1)
                        .overlay(Color.grisPArtree)
                        .padding(.vertical, 8)

                    Text("Prix")
                        .foregroundStyle(.grisArtree)
                        .font(.custom("Inter18pt-Regular", size: 14))
                    HStack(spacing: 8) {
                        Button {
                            withAnimation {
                                prix = "Gratuit"
                            }
                        } label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 18)
                                    .fill(prix == "Gratuit" ? Color.orangeArtree : Color.grisPArtree)
                                    .stroke(Color.grisArtree, lineWidth: 1)
                                    .frame(width: 90, height: 36)
                                Text("Gratuit")
                                    .foregroundStyle(prix == "Gratuit" ? Color.blancArtree : Color.grisArtree)
                                    .font(.custom("Inter18pt-SemiBold", size: 14))
                            }
                        }
                        .buttonStyle(.plain)
                        Button {
                            withAnimation {
                                prix = "Payant"
                            }
                        } label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 18)
                                    .fill(prix == "Payant" ? Color.orangeArtree : Color.grisPArtree)
                                    .stroke(Color.grisArtree, lineWidth: 1)
                                    .frame(width: 90, height: 36)
                                Text("Payant")
                                    .foregroundStyle(prix == "Payant" ? Color.blancArtree : Color.grisArtree)
                                    .font(.custom("Inter18pt-SemiBold", size: 14))
                            }
                        }
                        .buttonStyle(.plain)
                        Spacer()
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 30)
            }
        }
    }
}

#Preview {
    CreateEventView()
}
