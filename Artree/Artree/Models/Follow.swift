//
//  Follow.swift
//  Artree
//
//  Created by Apprenant 91 on 14/10/2026.
//

import SwiftUI

struct Membre: Identifiable {
    let id = UUID()
    var name: String
    var photo: String
    var statut: String
}

let membres = [
    Membre(name: "@kattyrose", photo: "kattyrose", statut: "Abonnements"),
    Membre(name: "@pineguini", photo: "pineguini", statut: "Abonnements"),
    Membre(name: "@ovnilovia", photo: "ovnilovia", statut: "Abonnements"),
    Membre(name: "@bearguini", photo: "bearguini", statut: "Abonnements"),
    Membre(name: "@tigroune", photo: "tigroune", statut: "Abonnements"),
    Membre(name: "@cetelem", photo: "cetelem", statut: "Abonnements"),
    Membre(name: "@whiskey", photo: "whiskey", statut: "Abonnements"),
    Membre(name: "@monkeygoo", photo: "monkeygoo", statut: "Abonnements"),
    Membre(name: "@saitaman", photo: "saitaman", statut: "Abonnements"),
    Membre(name: "@smartboy", photo: "smartboy", statut: "Abonnements"),
    Membre(name: "@sigmanifik", photo: "sigmanifik", statut: "Abonnements"),
    Membre(name: "@chat.charo", photo: "chatcharo", statut: "Abonnements"),
    Membre(name: "@zehahaha", photo: "zehahaha", statut: "Abonnements"),
    Membre(name: "@aniweb", photo: "aniweb", statut: "Abonnements"),
    Membre(name: "@owhellnah", photo: "owhellnah", statut: "Abonnements"),
    Membre(name: "@comeoonn", photo: "comeoonn", statut: "Abonnements"),
    Membre(name: "@lunaroux", photo: "lunaroux", statut: "Abonnés"),
    Membre(name: "@picasso42", photo: "picasso42", statut: "Abonnés"),
    Membre(name: "@mariepaint", photo: "mariepaint", statut: "Abonnés"),
    Membre(name: "@artbyleo", photo: "artbyleo", statut: "Abonnés")
]
