//
//  GetCharacterDetailsUseCase.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

import Foundation

struct GetCharacterDetailsUseCase {
    private let repository: CharactersRepository
    
    init(repository: CharactersRepository) {
        self.repository = repository
    }
    
    func execute(id: Int) async throws(AppError) -> Character {
        do {
            return try await repository.getCharacter(id: id)
        } catch let error as AppError {
            throw error
        } catch {
            throw AppError.custom(error.localizedDescription)
        }
    }
}
