//
//  GetCharactersUseCase.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

@MainActor
struct GetCharactersUseCase {
    private let repository: CharactersRepository
    
    init(repository: CharactersRepository) {
        self.repository = repository
    }
    
    func execute(page: Int, species: String? = nil) async throws -> [Character] {
        try await repository.getCharacters(page: page, species: species)
    }
}
