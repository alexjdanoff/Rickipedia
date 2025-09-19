//
//  RickipediaApp.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

import SwiftUI

@main
struct RickipediaApp: App {
    @StateObject private var coordinator = AppCoordinator(container: DIContainer())
    private let imageCache = ImageCache()
    
    var body: some Scene {
        WindowGroup {
            RootView(coordinator: coordinator)
                .environment(\.imageCache, imageCache)
        }
    }
}
