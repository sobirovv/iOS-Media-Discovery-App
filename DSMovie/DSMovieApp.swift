//
//  DSMovieApp.swift
//  DSMovie
//
//  Created by Dilshod Sobirov on 26/12/2025.
//

import SwiftUI
import SwiftData

@main
struct DSMovieApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Title.self)
    }
}
