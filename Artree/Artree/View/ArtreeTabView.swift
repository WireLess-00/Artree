//
//  ArtreeTabView.swift
//  Artree
//
//  Created by Apprenant 85 on 07/10/2026.
//


import SwiftUI

struct ArtreeTabView: View {
    @State private var ongletSelectionne = 0
    var body: some View {
        VStack(spacing: 0) {
                switch ongletSelectionne {
                case 0:
                    EventMapsView()
                case 1:
                    PostView()
                case 2:
                    ListFavorisView()
                default:
                    ProfilView()
            }
            HStack {
                ButtonTabV(titre: "Carte", icone: "map",
                             numero: 0, selection: $ongletSelectionne)

                ButtonTabV(titre: "Publications", icone: "photo.on.rectangle.angled",
                             numero: 1, selection: $ongletSelectionne)

               ButtonTabV(titre: "Favoris", icone: "star.circle",
                             numero: 2, selection: $ongletSelectionne)

                ButtonTabV(titre: "Profil", icone: "person.crop.circle",
                             numero: 3, selection: $ongletSelectionne)
            }
            .frame(height: 65)
            .background(Color.bleuFArtree)
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.blancArtree.opacity(0.4), lineWidth: 1))
            .padding(.bottom, 4)
            .padding(.horizontal, 3)
        }
        .background(Color.bleuFArtree.ignoresSafeArea())
    }
}

#Preview {
    ArtreeTabView()
}
