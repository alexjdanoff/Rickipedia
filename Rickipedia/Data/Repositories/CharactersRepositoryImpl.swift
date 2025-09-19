//
//  CharactersRepositoryImpl.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

import Foundation

final class CharactersRepositoryImpl: CharactersRepository {
    private let api: RickAndMortyAPIProtocol
    private let cache: CharactersCacheDataSourceProtocol
    
    init(api: RickAndMortyAPIProtocol, cacheDataSource: CharactersCacheDataSourceProtocol) {
        self.api = api
        self.cache = cacheDataSource
    }
    
    func getCharacters(page: Int, species: String?) async throws -> [Character] {
        let key = "characters_page_\(page)_species_\(species ?? "all")"
        
        if let cached = cache.getCharacters(forKey: key) {
            return cached
        }
        
        let characters = try await api.getCharacters(page: page, species: species)
        cache.saveCharacters(characters, forKey: key)
        return characters
    }
    
    func getCharacter(id: Int) async throws -> Character {
        let key = "character_\(id)"
        
        if let cached = cache.getCharacter(forKey: key), cached.id == id {
            return cached
        }
        
        let character = try await api.getCharacter(id: id)
        cache.saveCharacter(character, forKey: key)
        return character
    }
}
