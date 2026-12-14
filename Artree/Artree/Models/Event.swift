//
//  Event.swift
//  Artree
//
//  Created by Apprenant 85 on 07/10/2026.
//
import Foundation

struct Event: Identifiable {
    let id = UUID()
    let nameEvent: String
    let latitude: Double
    let longitude: Double
    let imageEvent: String
    let descriptionEvent: String
    let dateEvent: String
    let startHourEvent: String
    let endHourEvent: String
    let localisationEvent: String
    let addressEvent: String
    let distance: String
    let type: String
    let mentionUserEvent: String
    let commentEvent: String
    let category : [String]
    let maxPlaces: Int
    let isFree: Bool
    let price: Double
    let isFavorite: Bool
    let ppUserEvent: String
    
}

let categories = ["Art Visual", "Musique", "Art de la Scène", "Sport", "Architecture", "Sculpture", "Musique", "Littérature / Poésie", "NuMédia","Arts Plastiques", "Arts Décoratifs", "Métiers d'Art","Bande Dessinée"   ]
let eventPrices = ["Gratuit", "Payant"]

let artEventsToulouse: [Event] = [
    Event(
        nameEvent: "Exposition Nocturne : Sculptures & Lumières",
        latitude: 43.60050964355469,
        longitude: 1.4463402032852173,
        imageEvent: "augustins_sculptures",
        descriptionEvent: "Parcours nocturne à la découverte des collections de sculptures médiévales et de la Renaissance illuminées pour l'occasion.",
        dateEvent: "24/10/2026",
        startHourEvent: "19:00",
        endHourEvent: "22:30",
        localisationEvent: "Musée des Augustins",
        addressEvent: "21 Rue de Metz, 31000 Toulouse",
        distance: "0.8 km",
        type: "Exposition",
        mentionUserEvent: "@musee_augustins",
        commentEvent: "Vernissage exclusif avec animation musicale classique.",
        category: ["Sculpture", "Histoire", "Nocturne"],
        maxPlaces: 120,
        isFree: false,
        price: 8.50,
        isFavorite: false,
        ppUserEvent: "PhotoP1"
    ),
    Event(
        nameEvent: "Rétrospective Art Contemporain & Engagement",
        latitude: 43.6006871,
        longitude: 1.4289911,
        imageEvent: "abattoirs_art_contemporain",
        descriptionEvent: "Une grande rétrospective réunissant des œuvres majeures d'artistes contemporains sur le thème des enjeux environnementaux.",
        dateEvent: "05/11/2026",
        startHourEvent: "10:00",
        endHourEvent: "18:00",
        localisationEvent: "Les Abattoirs, FRAC Occitanie",
        addressEvent: "76 Allées Charles de Fitte, 31300 Toulouse",
        distance: "1.5 km",
        type: "Exposition",
        mentionUserEvent: "@lesabattoirs",
        commentEvent: "Entrée libre pour les étudiants sur présentation de la carte.",
        category: ["Art Contemporain", "Peinture", "Installation"],
        maxPlaces: 250,
        isFree: false,
        price: 10.00,
        isFavorite: true,
        ppUserEvent: "PhotoP2"
    ),
    Event(
        nameEvent: "Atelier Street Art & Graff au Port Viguerie",
        latitude: 43.5982179,
        longitude: 1.4317025,
        imageEvent: "street_art_viguerie",
        descriptionEvent: "Initiation à la fresque murale et au pochoir animée par un artiste graffeur toulousain le long de la Garonne.",
        dateEvent: "12/11/2026",
        startHourEvent: "14:00",
        endHourEvent: "17:00",
        localisationEvent: "Port Viguerie",
        addressEvent: "Place Intérieure Saint-Cyprien, 31300 Toulouse",
        distance: "1.1 km",
        type: "Atelier",
        mentionUserEvent: "@streetart_toulouse",
        commentEvent: "Matériel fourni sur place (bombes de peinture éco-responsables, masques).",
        category: ["Street Art", "Atelier", "En plein air"],
        maxPlaces: 20,
        isFree: true,
        price: 0.00,
        isFavorite: false,
        ppUserEvent: "PhotoP3"
    ),
    Event(
        nameEvent: "Projections & Photographie : Toulouse Rétro",
        latitude: 43.5980333,
        longitude: 1.4368215,
        imageEvent: "galerie_chateau_eau",
        descriptionEvent: "Exposition photographique retraçant l'architecture et la vie culturelle toulousaine des années 1950 à nos jours.",
        dateEvent: "18/11/2026",
        startHourEvent: "13:30",
        endHourEvent: "19:00",
        localisationEvent: "Galerie Le Château d'Eau",
        addressEvent: "1 Place Laganne, 31300 Toulouse",
        distance: "0.6 km",
        type: "Photographie",
        mentionUserEvent: "@chateaudeau_photo",
        commentEvent: "Visite guidée gratuite à 15h00.",
        category: ["Photographie", "Histoire", "Architecture"],
        maxPlaces: 60,
        isFree: false,
        price: 4.00,
        isFavorite: false,
        ppUserEvent: "PhotoP4"
    ),
    Event(
        nameEvent: "Vernissage collectif : Les Jeunes Talents de la Ville Rose",
        latitude: 43.6033821105957,
        longitude: 1.4477229118347168,
        imageEvent: "marche_victor_hugo_art",
        descriptionEvent: "Découverte des œuvres picturales et visuelles de diplômés des Beaux-Arts de Toulouse autour d'un apéritif.",
        dateEvent: "01/12/2026",
        startHourEvent: "18:30",
        endHourEvent: "21:30",
        localisationEvent: "Espace Saint-Jérôme",
        addressEvent: "2 Rue Saint-Jérôme, 31000 Toulouse",
        distance: "0.3 km",
        type: "Vernissage",
        mentionUserEvent: "@beauxartstoulouse",
        commentEvent: "Venez échanger directement avec les artistes présents.",
        category: ["Peinture", "Jeune Création", "Social"],
        maxPlaces: 80,
        isFree: true,
        price: 0.00,
        isFavorite: true,
        ppUserEvent: "PhotoP5"
    )
]
