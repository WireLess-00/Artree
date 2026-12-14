//
//  FavCreaView.swift
//  Artree
//
//  Created by Apprenant 85 on 12/10/2026.
//

import SwiftUI

struct FavCreaView: View {
    @Environment(\.dismiss) var dismiss
    @State var nom = ""
    @State var description = ""
    @State var estPrive = true

    var body: some View {
        ZStack {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Text("Créer une liste")
                        .font(.system(size: 34, weight: .bold, design: .serif))
                        .foregroundColor(Color.blancArtree)
                    Spacer()
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 40))
                            .foregroundColor(Color.bleuFArtree)
                    }
                }
                Text("NOM DE LA LISTE")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(Color.blancArtree)
                ZStack {
                    Rectangle().fill(Color.grisPArtree).cornerRadius(16).frame(height: 58)
                    TextField("", text: $nom, prompt: Text("Nom de la liste").foregroundColor(Color.grisArtree))
                        .foregroundColor(Color.blancArtree)
                        .padding(.horizontal, 18)
                }
                Text("DESCRIPTION")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(Color.blancArtree)
                ZStack {
                    Rectangle().fill(Color.grisPArtree).cornerRadius(16).frame(height: 58)
                    TextField("", text: $description, prompt: Text("Ajoutez une description").foregroundColor(Color.grisArtree))
                        .foregroundColor(Color.blancArtree)
                        .padding(.horizontal, 18)
                }
                ZStack {
                    Rectangle().fill(Color.grisPArtree).cornerRadius(16).frame(height: 80)
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("LISTE PRIVÉE")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(Color.blancArtree)
                            Text("Seuls vous pourrez la voir")
                                .font(.system(size: 14))
                                .foregroundColor(Color.grisArtree)
                        }
                        Spacer()
                        Toggle("", isOn: $estPrive)
                            .labelsHidden()
                    }
                    .padding(.horizontal, 18)
                }

                HStack(spacing: 14) {
                    Button {
                        dismiss()
                    } label: {
                        ZStack {
                            Rectangle().fill(Color.bleuFArtree).cornerRadius(16).frame(height: 62)
                            RoundedRectangle(cornerRadius: 16).stroke(Color.orangeArtree, lineWidth: 1.5).frame(height: 62)
                            Text("Annuler")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(Color.orangeArtree)
                        }
                    }
                    Button {
                        dismiss()
                    } label: {
                        ZStack {
                            Rectangle().fill(Color.orangeArtree).cornerRadius(16).frame(height: 62)
                            Text("Créer")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(Color.bleuFArtree)
                        }
                    }
                }
            }
            .padding(20)
        }
        .background(
            RoundedRectangle(cornerRadius: 25)
                .fill(Color.bleuFArtree)
                .overlay(
                    RoundedRectangle(cornerRadius: 25)
                        .stroke(Color.blancArtree, lineWidth: 1.5)
                )
        )
        .padding(.horizontal, 12)
        .padding(.bottom, 6)
        .presentationDetents([.height(610)])
        .presentationBackground(.clear)
    }
    }


#Preview {
    Text("Test")
        .sheet(isPresented: .constant(true)) {
            FavCreaView()
        }
}
