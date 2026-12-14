//
//  Notification.swift
//  Artree
//
//  Created by Apprenant 85 on 07/10/2026.
//
import Foundation

struct Notification: Identifiable {
    var id = UUID()
    var section: String
    var type: String
    var message: String
    var date: String
}

let notificationSections = ["Événement", "À Suivre", "Contenu"]
let notificationTypes = ["Nouvel événement", "Rappel événement", "Nouvel abonné", "J'aime", "Commentaire", "Repost"]
