//
//  CharacterResponseDTO.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

import Networking

struct CharactersResponseDTO: Decodable {
    let info: InfoDTO
    let results: [CharacterDTO]
}

extension CharactersResponseDTO: EmptyResponseRepresentable {
    static var emptyValue: CharactersResponseDTO {
        CharactersResponseDTO(
            info: InfoDTO(count: 0, pages: 0, next: nil, prev: nil),
            results: []
        )
    }
}
