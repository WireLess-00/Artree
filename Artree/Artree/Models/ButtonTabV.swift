//
//  ButtonTabV.swift
//  Artree
//
//  Created by Apprenant 85 on 11/10/2026.
//

import SwiftUI

struct ButtonTabV: View {

    let titre: String
    let icone: String
    let numero: Int
    @Binding var selection: Int

    var body: some View {
        Button {
            selection = numero
        } label: {
            VStack(spacing: 4) {
                Image(systemName: icone)
                    .font(.system(size: 20))
                Text(titre)
                    .font(.custom("Inter18pt-SemiBold", size: 10))
                    .lineLimit(1)
            }
            .foregroundStyle(.white)
            .padding(.vertical, 8)
            .padding(.horizontal, 6)
            .background(
                Capsule()
            .fill(selection == numero ? Color.orangeArtree : Color.clear)
            )
        }
        .frame(maxWidth: .infinity)
    }
}
