//
//  EventMapsView.swift
//  Artree
//
//  Created by Apprenant 85 on 07/10/2026.
//

import SwiftUI
import MapKit

struct EventMapsView: View {
    @State private var searchText: String = ""
    @State private var isOpen: Bool = true
    var events: [Event] = artEventsToulouse
    var body: some View {
        NavigationStack {
            ZStack {
                Color.bleuFArtree
                    .ignoresSafeArea()

                VStack(spacing: 0) {
                    HStack {
                        Image("logoArtree")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 70, height: 70)
                            .accessibilityLabel(Text("Logo d'Artree"))
                        Text("Événements")
                            .font(.custom("DMSerifText-Regular", size: 30))
                            .foregroundStyle(.blancArtree)
                        Spacer()

                        NavigationLink(destination: NotifView()) {
                            ZStack {
                                Circle()
                                    .fill(Color.bleuFArtree)
                                    .stroke(Color.blancArtree, lineWidth: 1)
                                    .frame(width: 40, height: 40)

                                Image(systemName: "bell.fill")
                                    .foregroundStyle(.orangeArtree)
                            }
                        }
                        .padding(.trailing, 16)
                    }
                    Rectangle()
                        .fill(Color.orangeArtree)
                        .frame(height: 1)

                    ZStack(alignment: .top) {
                        Map {
                            ForEach(events) { event in
                                Annotation(event.nameEvent,
                                           coordinate: CLLocationCoordinate2D(
                                            latitude: event.latitude,
                                            longitude: event.longitude)) {
                                    NavigationLink(destination: EventDetailView(event: event)) {
                                        Image("location-pin")
                                            .resizable()
                                            .scaledToFill()
                                            .frame(width: 40, height: 30)
                                    }
                                }
                            }
                        }
                        .environment(\.colorScheme, .dark)

                        HStack(spacing: 10) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.grisPArtree.opacity(0.8))
                                    .stroke(Color.blancArtree, lineWidth: 1)
                                    .frame(width: 310, height: 40)

                                HStack(spacing: 8) {
                                    Image(systemName: "magnifyingglass")
                                        .foregroundStyle(.blancArtree)

                                    TextField("", text: $searchText,
                                              prompt:
                                                Text("Votre recherche")
                                                    .foregroundStyle(.grisArtree.opacity(0.7)))
                                        .font(.custom("Inter18pt-Regular", size: 16))
                                        .foregroundStyle(.blancArtree)
                                        .accentColor(.orangeArtree)
                                }
                                .padding(.horizontal, 20)
                            }

                            NavigationLink(destination: CreateEventView()) {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color.orangeArtree.opacity(0.8))
                                        .stroke(Color.blancArtree, lineWidth: 1)
                                        .frame(width: 55, height: 40)

                                    Image(systemName: "plus")
                                        .fontWeight(.bold)
                                        .foregroundStyle(.blancArtree)
                                }
                            }
                        }
                        .padding(16)
                    }

                    ZStack(alignment: .top) {
                        RoundedRectangle(cornerRadius: 15)
                            .fill(Color.grisPArtree)
                            .stroke(Color.grisArtree, lineWidth: 1.5)
                            .frame(maxWidth: .infinity)
                            .frame(width: 390, height: isOpen ? 200 : 60)

                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Text("AUTOUR DE MOI")
                                    .font(.custom("Inter18pt-SemiBold", size: 18))
                                    .foregroundStyle(.blancArtree)
                                Spacer()
                                Button(action: {
                                    isOpen = isOpen ? false : true
                                }) {
                                    Capsule()
                                        .fill(Color.orangeArtree)
                                        .frame(width: 40, height: 5)
                                }
                            }
                            .padding(.horizontal, 20)
                            .padding(.top, 18)
                            
                            if isOpen {

                                ScrollView(.horizontal, showsIndicators: false) {
                                    HStack(spacing: 12) {
                                        ForEach(events) { event in
                                            NavigationLink(destination: EventDetailView(event: event)) {
                                                ZStack {
                                                    RoundedRectangle(cornerRadius: 15)
                                                        .fill(Color.bleuFArtree)
                                                        .stroke(Color.grisArtree.opacity(0.4), lineWidth: 1)
                                                        .frame(width: 180, height: 120)

                                                    VStack(alignment: .leading, spacing: 8) {
                                                        ZStack(alignment: .topTrailing) {
                                                            Image(event.imageEvent)
                                                                .resizable()
                                                                .scaledToFill()
                                                                .frame(width: 150, height: 45)
                                                                .clipShape(RoundedRectangle(cornerRadius: 10))
                                                        }
                                                        Text(event.nameEvent.components(separatedBy: " ").prefix(2).joined(separator: " "))
                                                            .font(.custom("Inter18pt-SemiBold", size: 15))
                                                            .foregroundStyle(.blancArtree)

                                                        Text("\(event.dateEvent) · \(event.startHourEvent) - \(event.distance)")
                                                            .font(.custom("Inter18pt-SemiBold", size: 11))
                                                            .foregroundStyle(.grisArtree)
                                                    }
                                                    .padding(12)
                                                }
                                            }
                                        }
                                    }
                                    .padding(.horizontal, 16)
                                }
                            }
                        }
                    }
                }
            }
            .toolbar(.hidden, for: .navigationBar)
        }
    }
}

#Preview {
    EventMapsView()
}
