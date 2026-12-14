//
//  User.swift
//  Artree
//
//  Created by Apprenant 85 on 07/10/2026.
//

import Foundation

struct User: Identifiable {
    let id = UUID()
    var username: String
    var nameInUse: String
    var age: Int
    var bannerUser: String
    var ppProfil: String
    var email: String
    var password: String
    var bio: String
    var localisationUser: String
    var interests: [String]
    var artSkills: [ArtSkill]
    var isPrivate: Bool
    var followingCount: Int
    var followersCount: Int
    var eventsCount: Int
    
}

struct ArtSkill: Identifiable {
    let id = UUID()
    var discipline: String
    var experience: String
}

let experiences = ["Explorer/Vagabond", "Débutant", "Intermédiaire", "Expert", "Artiste", "Professionnel", "Créateur"]

let disciplines = ["Art Visual", "Musique", "Art de la Scène", "Sport", "Architecture", "Sculpture", "Littérature / Poésie", "NuMédia", "Arts Plastiques", "Arts Décoratifs", "Métiers d'Art", "Bande Dessinée","Autres..."]

let allInterests = [
    "Art contemporain", "Impressionnisme", "Surréalisme", "Abstrait", "Manga", "Hip-hop"
]

let simpleUser: User = User(
    username: "Céli.art",
    nameInUse: "Célia",
    age: 22,
    bannerUser: "banner",
    ppProfil: "profil",
    email: "Céliart@gmail.com",
    password: "motdepasse",
    bio: "Artiste pluridisciplinaire passionnée par la photographie, la peinture, la musique et la cinématographie. J'explore le monde à travers l'art. ✦",
    localisationUser: "Toulouse, France",
    interests: ["Peinture", "Photographie"],
    artSkills: [
        ArtSkill(discipline: "Arts Plastiques", experience: experiences[3]),
        ArtSkill(discipline: "Art Visual", experience: experiences[1])
    ],
    isPrivate: false,
    followingCount: 17,
    followersCount: 10269,
    eventsCount: 6
)
