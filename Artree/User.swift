//
//  User.swift
//  Artree
//
//  Created by Apprenant 85 on 07/10/2026.
//

struct User: Identifiable{
    var id: UUID = UUID()
    var username: String
    var nameInUse: String
    var age: Int
    var bannerUser: String
    var ppProfil: String
    var email: String
    var password: String
    var bio : String
    var localisationUser : String
    var interests : [String]
    var artSkills: [ArtSkill]
    var isPrivate: Bool : False
    var followingCount: Int
  var followersCount: Int
  var eventsCount: Int
}

