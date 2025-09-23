//
//  GetCharactersUseCase.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

import Foundation

struct GetCharactersUseCase {
    private let repository: CharactersRepository
    
    init(repository: CharactersRepository) {
        self.repository = repository
    }
    
    func execute(page: Int, species: String? = nil) async throws -> [Character] {
        do {
            return try await repository.getCharacters(page: page, species: species).results
        } catch let error as AppError {
            throw error
        } catch {
            throw AppError.custom(error.localizedDescription)
        }
    }
}
