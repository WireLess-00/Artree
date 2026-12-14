//
//  EventDetailView.swift
//  Artree
//
//  Created by Apprenant 85 on 07/10/2026.
//

import SwiftUI
import MapKit

struct EventDetailView: View {
    let event: Event
    @Environment(\.dismiss) var dismiss

    var body: some View {
        ZStack {
            Color.bleuFArtree
                .ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {

                    ZStack(alignment: .bottomLeading) {
                        Color.clear
                            .overlay(
                                Image(event.imageEvent)
                                    .resizable()
                                    .scaledToFill()
                                    .opacity(0.45)
                            )
                            .clipped()

                        VStack(alignment: .leading, spacing: 4) {
                            Text(event.nameEvent)
                                .font(.custom("DMSerifText-Regular", size: 25))
                                .foregroundStyle(.white)
                                .padding(.horizontal, 4)
                                .padding(.vertical, 1)
                            Text("\(event.type) · Toulouse")
                                .foregroundStyle(.white)
                        }
                        .padding(16)
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 340)
                    .clipShape(
                        UnevenRoundedRectangle(
                            bottomLeadingRadius: 25,
                            bottomTrailingRadius: 25
                        )
                    )

                    HStack(spacing: 10) {
                        Image(event.ppUserEvent)
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 50, height: 50)
                            .clipShape(Circle())

                        VStack(alignment: .leading) {
                            Text("ORGANISATEUR")
                                .font(.custom("Inter18pt-SemiBold", size: 12))
                                .foregroundStyle(.grisArtree)
                            Text(event.mentionUserEvent)
                                .foregroundStyle(.blancArtree)
                        }
                        Spacer()
                        Button(action: {
                        }) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.orangeArtree, lineWidth: 1)
                                    .frame(width: 80, height: 40)
                                Text("Favoris")
                                    .foregroundStyle(.orangeArtree)
                            }
                        }
                        Button(action: {
                        }) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.grisArtree, lineWidth: 1)
                                    .frame(width: 80, height: 40)
                                Text("Signaler")
                                    .foregroundStyle(.grisArtree)
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                    Divider()
                        .background(Color.grisArtree)

                    Text("INFORMATIONS")
                        .font(.custom("Inter18pt-SemiBold", size: 12))
                        .foregroundStyle(.grisArtree)
                        .padding(.horizontal, 16)

                    HStack(spacing: 12) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 15)
                                .fill(Color.grisPArtree)
                                .stroke(Color.grisArtree.opacity(0.4), lineWidth: 1)
                                .frame(height: 60)
                            HStack {
                                Image(systemName: "calendar")
                                    .foregroundStyle(.orangeArtree)
                                VStack(alignment: .leading) {
                                    Text("Date")
                                        .font(.custom("Inter18pt-Regular", size: 12))
                                        .foregroundStyle(.grisArtree)
                                    Text(event.dateEvent)
                                        .foregroundStyle(.blancArtree)
                                }
                                Spacer()
                            }
                            .padding(12)
                        }

                        ZStack {
                            RoundedRectangle(cornerRadius: 15)
                                .fill(Color.grisPArtree)
                                .stroke(Color.grisArtree.opacity(0.4), lineWidth: 1)
                                .frame(height: 60)
                            HStack {
                                Image(systemName: "clock")
                                    .foregroundStyle(.orangeArtree)
                                VStack(alignment: .leading) {
                                    Text("Heure")
                                        .font(.custom("Inter18pt-Regular", size: 12))
                                        .foregroundStyle(.grisArtree)
                                    Text("\(event.startHourEvent) - \(event.endHourEvent)")
                                        .foregroundStyle(.blancArtree)
                                }
                                Spacer()
                            }
                            .padding(12)
                        }
                    }
                    .padding(.horizontal, 16)

                    ZStack {
                        RoundedRectangle(cornerRadius: 15)
                            .fill(Color.grisPArtree)
                            .stroke(Color.grisArtree.opacity(0.4), lineWidth: 1)
                            .frame(height: 60)
                        HStack {
                            Image(systemName: "mappin.and.ellipse")
                                .foregroundStyle(.orangeArtree)
                            VStack(alignment: .leading) {
                                Text("Lieu")
                                    .font(.custom("Inter18pt-Regular", size: 12))
                                    .foregroundStyle(.grisArtree)
                                Text(event.localisationEvent)
                                    .foregroundStyle(.blancArtree)
                            }
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundStyle(.grisArtree)
                        }
                        .padding(12)
                    }
                    .padding(.horizontal, 16)

                    Divider()
                        .background(Color.grisArtree)

                    HStack {
                        VStack(alignment: .leading) {
                            Text("11 participants")
                                .foregroundStyle(.blancArtree)
                            Text("sur \(event.maxPlaces) places disponibles")
                                .font(.custom("Inter18pt-Regular", size: 12))
                                .foregroundStyle(.grisArtree)
                        }
                        Spacer()
                        Button {
                            dismiss()
                        } label: {
                            ZStack {
                                Capsule()
                                    .fill(Color.orangeArtree)
                                    .frame(width: 100, height: 36)
                                Text("Rejoindre")
                                    .foregroundStyle(.blancArtree)
                            }
                        }
                    }
                    .padding(.horizontal, 16)

                    Divider()
                        .background(Color.grisArtree)

                    Text("DESCRIPTION")
                        .font(.custom("Inter18pt-SemiBold", size: 12))
                        .foregroundStyle(.grisArtree)
                        .padding(.horizontal, 16)

                    Text(event.descriptionEvent)
                        .foregroundStyle(.blancArtree)
                        .padding(.horizontal, 16)

                    Text(event.category.joined(separator: " · "))
                        .foregroundStyle(.orangeArtree)
                        .padding(.horizontal, 16)

                    Divider()
                        .background(Color.grisArtree)

                    Text("CARTE & ACCÈS")
                        .font(.custom("Inter18pt-SemiBold", size: 12))
                        .foregroundStyle(.grisArtree)
                        .padding(.horizontal, 16)

                    Map {
                        Annotation(event.nameEvent,
                                   coordinate: CLLocationCoordinate2D(
                                    latitude: event.latitude,
                                    longitude: event.longitude)) {
                            Image("location-pin")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 40, height: 30)
                        }
                    }
                    .environment(\.colorScheme, .dark)
                    .frame(height: 180)
                    .cornerRadius(15)
                    .padding(.horizontal, 16)

                    HStack {
                        Image(systemName: "figure.walk")
                            .foregroundStyle(.orangeArtree)
                        Text("À \(event.distance) de vous")
                            .foregroundStyle(.grisArtree)
                    }
                    .padding(.horizontal, 16)
                    Divider()
                        .background(Color.grisArtree)

                    Text("EN SAVOIR PLUS")
                        .font(.custom("Inter18pt-SemiBold", size: 12))
                        .foregroundStyle(.grisArtree)
                        .padding(.horizontal, 16)

                    HStack(spacing: 12) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 15)
                                .fill(Color.grisPArtree)
                                .stroke(Color.grisArtree.opacity(0.4), lineWidth: 1)
                                .frame(height: 100)
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("PRIX")
                                        .font(.custom("Inter18pt-Regular", size: 12))
                                        .foregroundStyle(.grisArtree)
                                    Text(event.isFree ? "Gratuit" : "\(event.price, specifier: "%.2f")€")
                                        .font(.custom("Inter18pt-Bold", size: 20))
                                        .foregroundStyle(.orangeArtree)
                                    Text(event.isFree ? "entrée libre" : "par personne")
                                        .font(.custom("Inter18pt-Regular", size: 12))
                                        .foregroundStyle(.grisArtree)
                                }
                                Spacer()
                            }
                            .padding(12)
                        }
                        ZStack {
                            RoundedRectangle(cornerRadius: 15)
                                .fill(Color.grisPArtree)
                                .stroke(Color.grisArtree.opacity(0.4), lineWidth: 1)
                                .frame(height: 100)
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("TYPE")
                                        .font(.custom("Inter18pt-Regular", size: 12))
                                        .foregroundStyle(.grisArtree)
                                    Text(event.type)
                                        .font(.custom("Inter18pt-Bold", size: 20))
                                        .foregroundStyle(.blancArtree)
                                    Text("Culturel")
                                        .font(.custom("Inter18pt-Regular", size: 12))
                                        .foregroundStyle(.grisArtree)
                                }
                                Spacer()
                            }
                            .padding(12)
                        }
                        ZStack {
                            RoundedRectangle(cornerRadius: 15)
                                .fill(Color.grisPArtree)
                                .stroke(Color.grisArtree.opacity(0.4), lineWidth: 1)
                                .frame(height: 100)
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("PLACES")
                                        .font(.custom("Inter18pt-Regular", size: 12))
                                        .foregroundStyle(.grisArtree)
                                    Text("\(event.maxPlaces)")
                                        .font(.custom("Inter18pt-Bold", size: 20))
                                        .foregroundStyle(.blancArtree)
                                    Text("max")
                                        .font(.custom("Inter18pt-Regular", size: 12))
                                        .foregroundStyle(.grisArtree)
                                }
                                Spacer()
                            }
                            .padding(12)
                        }
                    }
                    .padding(.horizontal, 16)
                    Divider()
                        .background(Color.grisArtree)
                    Button {
                        dismiss()
                    } label: {
                        ZStack {
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color.orangeArtree)
                                .frame(height: 56)
                            HStack {
                                Text("Réserver ma place")
                                Image(systemName: "arrow.right")
                            }
                            .font(.custom("Inter18pt-SemiBold", size: 17))
                            .foregroundStyle(.blancArtree)
                        }
                    }
                    .padding(.horizontal, 16)
                    HStack {
                        Spacer()
                        Text("Annulation gratuite jusqu'à 48h avant l'événement")
                            .font(.custom("Inter18pt-Regular", size: 12))
                            .foregroundStyle(.grisArtree)
                        Spacer()
                    }
                    .padding(.bottom, 20)
                }
                .font(.custom("Inter18pt-Regular", size: 16))
            }
            .ignoresSafeArea(edges: .top)
        }
    }
}

#Preview {
    EventDetailView(event: artEventsToulouse[1])
}
