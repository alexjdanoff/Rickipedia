//
//  CharactersResponseDTO.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 23/9/25.
//

import Foundation

struct CharactersResponseDTO: Codable {
    let info: InfoDTO
    let results: [CharacterDTO]
}

struct InfoDTO: Codable {
    let count: Int
    let pages: Int
    let next: String?
    let prev: String?
}
