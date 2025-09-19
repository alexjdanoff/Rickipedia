//
//  CharactersCacheDataSource.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

import Foundation

protocol CharactersCacheDataSourceProtocol {
    func getCharacters(forKey key: String) -> [Character]?
    func saveCharacters(_ characters: [Character], forKey key: String)
    func getCharacter(forKey key: String) -> Character?
    func saveCharacter(_ character: Character, forKey key: String)
}

final class CharactersCacheDataSource: CharactersCacheDataSourceProtocol {
    private let cache: CacheManagerProtocol
    
    init(cache: CacheManagerProtocol) {
        self.cache = cache
    }
    
    func getCharacters(forKey key: String) -> [Character]? {
        guard let data = cache.get(forKey: key) else { return nil }
        guard let dtos = try? JSONDecoder().decode([CharacterDTO].self, from: data) else { return nil }
        return dtos.map { CharacterMapper.map(dto: $0) }
    }
    
    func saveCharacters(_ characters: [Character], forKey key: String) {
        let dtos = characters.map { character in
            CharacterDTO(
                id: character.id,
                name: character.name,
                status: character.status,
                species: character.species,
                gender: character.gender,
                origin: LocationReferenceDTO(name: character.origin.name, url: ""),
                location: LocationReferenceDTO(name: character.location.name, url: ""),
                image: character.imageURL
            )
        }
        if let data = try? JSONEncoder().encode(dtos) {
            cache.set(data, forKey: key)
        }
    }
    
    func getCharacter(forKey key: String) -> Character? {
        guard let data = cache.get(forKey: key) else { return nil }
        guard let dto = try? JSONDecoder().decode(CharacterDTO.self, from: data) else { return nil }
        return CharacterMapper.map(dto: dto)
    }
    
    func saveCharacter(_ character: Character, forKey key: String) {
        let dto = CharacterDTO(
            id: character.id,
            name: character.name,
            status: character.status,
            species: character.species,
            gender: character.gender,
            origin: LocationReferenceDTO(name: character.origin.name, url: ""),
            location: LocationReferenceDTO(name: character.location.name, url: ""),
            image: character.imageURL
        )
        if let data = try? JSONEncoder().encode(dto) {
            cache.set(data, forKey: key)
        }
    }
}
