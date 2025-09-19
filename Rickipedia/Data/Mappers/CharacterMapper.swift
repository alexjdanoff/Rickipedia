//
//  CharacterMapper.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

import Foundation

enum CharacterMapper {
    static func map(dto: CharacterDTO) -> Character {
        Character(
            id: dto.id,
            name: dto.name,
            status: dto.status,
            species: dto.species,
            gender: dto.gender,
            origin: LocationReference(name: dto.origin.name),
            location: LocationReference(name: dto.location.name),
            imageURL: dto.image
        )
    }
}
