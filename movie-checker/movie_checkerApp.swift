//
//  movie_checkerApp.swift
//  movie-checker
//
//  Created by меньков александр on 16.06.2026.
//

import SwiftUI
import FirebaseCore

@main
struct MovieExplorerApp: App {

    @AppStorage("isDarkMode") private var isDarkMode = false
    @StateObject private var favoritesVM = FavoritesViewModel()

    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environmentObject(favoritesVM)
                .preferredColorScheme(isDarkMode ? .dark : .light)
        }
    }
}
