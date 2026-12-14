//
//  ArtreeApp.swift
//  Artree
//
//  Created by Apprenant 85 on 07/10/2026.
//

import SwiftUI

@main
struct ArtreeApp: App {
    @State private var isLoggedIn = false
    
    var body: some Scene {
        WindowGroup {
            if isLoggedIn {
                ArtreeTabView()
            } else {
                SignInView(isLoggedIn: $isLoggedIn)
            }
        }
    }
}
