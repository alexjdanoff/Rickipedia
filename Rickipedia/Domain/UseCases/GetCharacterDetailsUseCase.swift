//
//  GetCharacterDetailsUseCase.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

struct GetCharacterDetailsUseCase {
    private let repository: CharactersRepository
    
    init(repository: CharactersRepository) {
        self.repository = repository
    }
    
    func execute(id: Int) async throws -> Character {
        try await repository.getCharacter(id: id)
    }
}
