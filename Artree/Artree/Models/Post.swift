//
//  Post.swift
//  Artree
//
//  Created by Apprenant 85 on 07/10/2026.
//
import Foundation

struct Post: Identifiable {
    var id = UUID()
    var namePost: String
    var imagePost: String
    var datePost: String
    var hourPost: String
    var text: String
    var commentsCount: Int
    var favoritesCount: Int
    var localisationPost: String
    var mentionUserPost: String
    var ppUserPost: String
    var isLiked: Bool
    var isDisliked: Bool
    var category : [String]
    var comments: [Comment]
    var favIcon: String = "star.circle"
    var likeIcon: String = "hand.thumbsup"
    var dislikeIcon: String = "hand.thumbsdown"
    var flagIcon: String = "flag"
}

let samplePosts: [Post] = [
    Post(
        namePost: "Atelier céramique Terre & Garonne",
        imagePost: "ceramique_atelier",
        datePost: "10/10/2026",
        hourPost: "10:20",
        text: "Il reste 3 places pour mon stage d'initiation au tournage de samedi prochain ! Pas besoin d'expérience, on repart avec ses pièces cuites un mois plus tard. Venez avec des vêtements qui ne craignent rien 😄",
        commentsCount: 4,
        favoritesCount: 78,
        localisationPost: "Saint-Cyprien, Toulouse",
        mentionUserPost: "@lea_ceramiste",
        ppUserPost: "PpPost1",
        isLiked: false,
        isDisliked: false,
        category: ["Céramique", "Atelier", "Promo"],
        comments: commentsCeramique
    ),

    Post(
        namePost: "Conseils aquarelle ?",
        imagePost: "",
        datePost: "10/10/2026",
        hourPost: "08:47",
        text: "Salut tout le monde ! Je me mets à l'aquarelle et mes couleurs deviennent toujours boueuses dès que je les mélange. Vous avez des astuces ou une marque de papier à me conseiller sans me ruiner ? Merci d'avance 🙏",
        commentsCount: 4,
        favoritesCount: 9,
        localisationPost: "Montaudran, Toulouse",
        mentionUserPost: "@thomas_debutant",
        ppUserPost: "PpPost5",
        isLiked: false,
        isDisliked: false,
        category: ["Aquarelle", "Débutant", "Conseils"],
        comments: commentsAquarelle
    ),

    Post(
        namePost: "Mon nouveau recueil d'illustrations",
        imagePost: "illustration_recueil",
        datePost: "09/10/2026",
        hourPost: "18:05",
        text: "Après un an de travail, mon recueil d'illustrations sur les rues de Toulouse est enfin disponible ! Chaque planche est dessinée à la maine. Merci à tous ceux qui m'ont soutenue ❤️",
        commentsCount: 0,
        favoritesCount: 23,
        localisationPost: "Les Carmes, Toulouse",
        mentionUserPost: "@manon_illustre",
        ppUserPost: "PpPost2",
        isLiked: true,
        isDisliked: false,
        category: ["Illustration", "Livre", "Promo"],
        comments: commentsIllustration
    ),

    Post(
        namePost: "Mon premier portrait, vos avis ?",
        imagePost: "portrait_crayon",
        datePost: "08/10/2026",
        hourPost: "21:12",
        text: "J'ai terminé mon tout premier portrait au crayon. Je trouve que les yeux ne sont pas très réussis… Est-ce que vous auriez des conseils pour les proportions du visage ? Soyez honnêtes, je veux progresser !",
        commentsCount: 4,
        favoritesCount: 57,
        localisationPost: "Les Minimes, Toulouse",
        mentionUserPost: "@sarah_crayon",
        ppUserPost: "PpPost3",
        isLiked: false,
        isDisliked: false,
        category: ["Dessin", "Portrait", "Débutant"],
        comments: commentsPortrait
    ),

    Post(
        namePost: "Photographe cherche modèles",
        imagePost: "",
        datePost: "07/10/2026",
        hourPost: "12:30",
        text: "Je prépare une série de portraits en lumière naturelle et je cherche 4 ou 5 personnes pour poser, de tous âges et tous profils. Séance gratuite, vous repartez avec les photos retouchées. Envoyez-moi un message si ça vous tente !",
        commentsCount: 4,
        favoritesCount: 44,
        localisationPost: "Capitole, Toulouse",
        mentionUserPost: "@julien_objectif31",
        ppUserPost: "PpPost4",
        isLiked: false,
        isDisliked: true,
        category: ["Photographie", "Portrait", "Collaboration"],
        comments: commentsModelesPhoto
    )
]
