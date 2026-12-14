//
//  Comment.swift
//  Artree
//
//  Created by Apprenant 85 on 07/10/2026.
//

import Foundation

struct Comment: Identifiable {
    var id = UUID()
    var author: String
    var authorPhoto: String
    var text: String
    var date: String
    var likes: Int
    var isLiked: Bool
    var isDisliked: Bool
}

let commentsCeramique: [Comment] = [
    Comment(author: "Léa",
            authorPhoto: "logoArtree",
            text: "Merci pour vos retours ! Il reste bien 3 places, je réponds aux messages ce soir.",
            date: "5 min",
            likes: 8,
            isLiked: false,
            isDisliked: false),
    Comment(author: "Karim",
            authorPhoto: "logoArtree",
            text: "J'ai fait l'atelier le mois dernier, franchement top. Léa est très patiente avec les débutants 👏",
            date: "12 min",
            likes: 21,
            isLiked: false,
            isDisliked: false),
    Comment(author: "Camille",
            authorPhoto: "logoArtree",
            text: "C'est possible de venir à deux ? Je voudrais offrir ça à ma sœur.",
            date: "25 min",
            likes: 5,
            isLiked: false,
            isDisliked: false),
    Comment(author: "Inès",
            authorPhoto: "logoArtree",
            text: "Dommage, je ne suis pas disponible samedi... Il y aura une autre session en novembre ?",
            date: "2 h",
            likes: 3,
            isLiked: false,
            isDisliked: false)
]

let commentsAquarelle: [Comment] = [
    Comment(author: "Clara",
            authorPhoto: "logoArtree",
            text: "Le secret c'est de laisser sécher la première couche avant d'en ajouter une autre. Mes couleurs étaient boueuses pour la même raison !",
            date: "10 min",
            likes: 14,
            isLiked: false,
            isDisliked: false),
    Comment(author: "Antoine",
            authorPhoto: "logoArtree",
            text: "Prends du papier 300 g minimum. Le papier fin gondole et les couleurs se mélangent n'importe comment.",
            date: "25 min",
            likes: 11,
            isLiked: false,
            isDisliked: false),
    Comment(author: "Sofia",
            authorPhoto: "logoArtree",
            text: "Pas besoin de marque chère au début, un bloc Canson fait très bien l'affaire. Et ne mélange pas plus de deux couleurs à la fois 😉",
            date: "1 h",
            likes: 9,
            isLiked: false,
            isDisliked: false),
    Comment(author: "Hugo",
            authorPhoto: "logoArtree",
            text: "Change ton eau souvent aussi, un pot d'eau sale ça ruine toutes les teintes claires.",
            date: "2 h",
            likes: 7,
            isLiked: false,
            isDisliked: false)
]

let commentsIllustration: [Comment] = [
    Comment(author: "Lucie",
            authorPhoto: "logoArtree",
            text: "Félicitations Manon ! Les planches que tu as montrées sont magnifiques, je veux le recueil !",
            date: "6 min",
            likes: 26,
            isLiked: false,
            isDisliked: false),
    Comment(author: "Marc",
            authorPhoto: "logoArtree",
            text: "On peut le trouver où exactement ?",
            date: "30 min",
            likes: 8,
            isLiked: false,
            isDisliked: false),
    Comment(author: "Manon",
            authorPhoto: "logoArtree",
            text: "Merci à tous, vous êtes adorables ! Je vous prépare un message avec les points de vente dans la semaine.",
            date: "3 h",
            likes: 19,
            isLiked: false,
            isDisliked: false)
]

let commentsPortrait: [Comment] = [
    Comment(author: "Nathan",
            authorPhoto: "logoArtree",
            text: "Pour un premier portrait c'est déjà très bien ! Les yeux se placent à la moitié de la hauteur de la tête, ça aide beaucoup.",
            date: "15 min",
            likes: 17,
            isLiked: false,
            isDisliked: false),
    Comment(author: "Zoé",
            authorPhoto: "logoArtree",
            text: "Je trouve le regard plutôt expressif, ne sois pas trop dure avec toi. Continue !",
            date: "40 min",
            likes: 13,
            isLiked: false,
            isDisliked: false),
    Comment(author: "Romain",
            authorPhoto: "logoArtree",
            text: "Un conseil : mesure l'espace entre les deux yeux, il fait à peu près la largeur d'un œil. Ça corrige pas mal de proportions.",
            date: "1 h",
            likes: 10,
            isLiked: false,
            isDisliked: false),
    Comment(author: "Emma",
            authorPhoto: "logoArtree",
            text: "Essaie de dessiner devant un miroir pour t'entraîner, c'est ce qui m'a le plus fait progresser.",
            date: "4 h",
            likes: 6,
            isLiked: false,
            isDisliked: false)
]

let commentsModelesPhoto: [Comment] = [
    Comment(author: "Chloé",
            authorPhoto: "logoArtree",
            text: "Ça m'intéresse beaucoup ! Je n'ai jamais fait de shooting, est-ce que c'est grave ?",
            date: "8 min",
            likes: 5,
            isLiked: false,
            isDisliked: false),
    Comment(author: "Mehdi",
            authorPhoto: "logoArtree",
            text: "Je t'envoie un message !",
            date: "35 min",
            likes: 7,
            isLiked: false,
            isDisliked: false),
    Comment(author: "Anaïs",
            authorPhoto: "logoArtree",
            text: "Tu as un lien vers ton portfolio ? Je voudrais voir ton style avant de me décider.",
            date: "1 h",
            likes: 9,
            isLiked: false,
            isDisliked: false),
    Comment(author: "Louis",
            authorPhoto: "logoArtree",
            text: "Les séances ont lieu où, à Capitole ou en extérieur ?",
            date: "3 h",
            likes: 3,
            isLiked: false,
            isDisliked: false)
]
