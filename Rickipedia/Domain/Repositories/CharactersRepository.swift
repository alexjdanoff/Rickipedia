//
//  CharactersRepository.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

import Foundation

protocol CharactersRepository {
    func getCharacters(page: Int, species: String?) async throws -> CharactersPage
    func getCharacter(id: Int) async throws -> Character
}
