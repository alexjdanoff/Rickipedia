//
//  RootView.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 18/9/25.
//

import SwiftUI

struct RootView: View {
    @ObservedObject var coordinator: AppCoordinator
    @Environment(\.colorScheme) private var scheme
    
    var body: some View {
        NavigationStack(path: $coordinator.path) {
            coordinator.build(screen: .charactersList)
                .navigationDestination(for: AppScreen.self, destination: coordinator.build)
        }
        .environment(\.theme, scheme == .dark ? .dark : .light)
        .tint((scheme == .dark ? Theme.dark : Theme.light).brand) 
    }
}
