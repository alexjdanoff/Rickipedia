//
//  CharactersRepositoryImpl.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 23/9/25.
//

import Foundation

final class CharactersRepositoryImpl: CharactersRepository {
    private let remote: CharactersRemoteDataSource
    private let local: CharactersLocalDataSource
    private let mapper: CharactersMapper

    init(remote: CharactersRemoteDataSource, local: CharactersLocalDataSource, mapper: CharactersMapper) {
        self.remote = remote
        self.local = local
        self.mapper = mapper
    }

    func getCharacters(page: Int, species: String?) async throws -> CharactersPage {
        if let cached = local.cachedCharacters(page: page, species: species) {
            return mapper.map(cached)
        }
        let fresh = try await remote.characters(page: page, species: species)
        local.saveCharacters(page: page, species: species, dto: fresh)
        return mapper.map(fresh)
    }

    func getCharacter(id: Int) async throws -> Character {
        if let cached = local.cachedCharacter(id: id) {
            return mapper.map(cached)
        }
        let fresh = try await remote.character(id: id)
        local.saveCharacter(id: id, dto: fresh)
        return mapper.map(fresh)
    }
}
