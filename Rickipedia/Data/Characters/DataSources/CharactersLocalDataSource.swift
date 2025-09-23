//
//  CharactersLocalDataSource.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 23/9/25.
//

import Foundation

protocol CharactersLocalDataSource {
    func cachedCharacters(page: Int, species: String?) -> CharactersResponseDTO?
    func saveCharacters(page: Int, species: String?, dto: CharactersResponseDTO)
    func cachedCharacter(id: Int) -> CharacterDTO?
    func saveCharacter(id: Int, dto: CharacterDTO)
}
