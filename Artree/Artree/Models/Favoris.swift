//
//  Favoris.swift
//  Artree
//
//  Created by Apprenant 85 on 07/10/2026.
//

import Foundation

struct Favoris: Identifiable {
    var id = UUID()
    var nameFavoris: String
    var coverImage: String
    var events: [Event]
    var posts: [Post]
}

let exemplesFavoris: [Favoris] = [
    Favoris(
        nameFavoris: "Peinture",
        coverImage: "peinture",
        events: [artEventsToulouse[2], artEventsToulouse[4]],
        posts: [samplePosts[1]]
    ),
    
    Favoris(
        nameFavoris: "Artiste",
        coverImage: "artiste",
        events: [artEventsToulouse[1]],
        posts: [samplePosts[0], samplePosts[2]]
    ),
    
    Favoris(
        nameFavoris: "Photo",
        coverImage: "photo",
        events: [artEventsToulouse[3]],
        posts: [samplePosts[4]]
    ),
    
    Favoris(
        nameFavoris: "Architecture",
        coverImage: "architecture",
        events: [artEventsToulouse[0]],
        posts: []
    )
]
