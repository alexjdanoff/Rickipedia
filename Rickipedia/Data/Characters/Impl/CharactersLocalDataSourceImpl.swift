//
//  CharactersLocalDataSourceImpl.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 23/9/25.
//

import Foundation

final class CharactersLocalDataSourceImpl: CharactersLocalDataSource {
    private let cache: CacheManagerProtocol
    private let decoder = JSONDecoder()
    private let encoder = JSONEncoder()

    init(cache: CacheManagerProtocol) {
        self.cache = cache
    }

    func cachedCharacters(page: Int, species: String?) -> CharactersResponseDTO? {
        let key = Self.charactersKey(page: page, species: species)
        guard let data = cache.get(forKey: key) else { return nil }
        return try? decoder.decode(CharactersResponseDTO.self, from: data)
    }

    func saveCharacters(page: Int, species: String?, dto: CharactersResponseDTO) {
        let key = Self.charactersKey(page: page, species: species)
        guard let data = try? encoder.encode(dto) else { return }
        cache.set(data, forKey: key)
    }

    func cachedCharacter(id: Int) -> CharacterDTO? {
        let key = Self.characterKey(id: id)
        guard let data = cache.get(forKey: key) else { return nil }
        return try? decoder.decode(CharacterDTO.self, from: data)
    }

    func saveCharacter(id: Int, dto: CharacterDTO) {
        let key = Self.characterKey(id: id)
        guard let data = try? encoder.encode(dto) else { return }
        cache.set(data, forKey: key)
    }
}

private extension CharactersLocalDataSourceImpl {
    static func charactersKey(page: Int, species: String?) -> String {
        "characters_page_\(page)_\(species?.replacingOccurrences(of: " ", with: "_") ?? "all")"
    }

    static func characterKey(id: Int) -> String {
        "character_\(id)"
    }
}
