//
//  AppCoordinator.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

import SwiftUI
import Combine

@MainActor
final class AppCoordinator: ObservableObject {
    @Published var path = NavigationPath()
    
    private let container: DIContainer
    
    init(container: DIContainer) {
        self.container = container
    }
    
    @ViewBuilder
    func build(screen: AppScreen) -> some View {
        switch screen {
        case .charactersList:
            CharactersListView(
                viewModel: CharactersListViewModel(
                    getCharactersUseCase: self.container.getCharactersUseCase
                ),
                coordinator: self
            )
            
        case .characterDetails(let character):
            CharacterDetailsView(
                viewModel: CharacterDetailsViewModel(
                    character: character,
                    getCharacterDetailsUseCase: self.container.getCharacterDetailsUseCase
                )
            )
        }
    }
    
    func push(_ screen: AppScreen) {
        path.append(screen)
    }
    
    func pop() {
        if !path.isEmpty {
            path.removeLast()
        }
    }
    
    func popToRoot() {
        path.removeLast(path.count)
    }
}
