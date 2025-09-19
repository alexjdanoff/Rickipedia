//
//  CharactersRepository.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

protocol CharactersRepository {
    func getCharacters(page: Int, species: String?) async throws -> [Character]
    func getCharacter(id: Int) async throws -> Character
}
