//
//  CharacterDetailsViewModel.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

import Foundation
import Combine

@MainActor
final class CharacterDetailsViewModel: ObservableObject {
    private let getCharacterDetailsUseCase: GetCharacterDetailsUseCase
    private let characterId: Int
    
    @Published var character: Character
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    init(character: Character, getCharacterDetailsUseCase: GetCharacterDetailsUseCase) {
        self.character = character
        self.characterId = character.id
        self.getCharacterDetailsUseCase = getCharacterDetailsUseCase
    }
    
    func loadDetails() async {
        guard !isLoading else { return }
        isLoading = true
        defer { isLoading = false }
        
        do {
            let details = try await getCharacterDetailsUseCase.execute(id: characterId)
            self.character = details
        } catch let error as AppError {
            if characterIsPlaceholder {
                self.errorMessage = error.localizedDescription
            }
        } catch {
            if characterIsPlaceholder {
                self.errorMessage = AppError.custom(error.localizedDescription).localizedDescription
            }
        }
    }
    
    private var characterIsPlaceholder: Bool {
        character.name.isEmpty &&
        character.species.isEmpty &&
        character.imageURL.isEmpty
    }
}

