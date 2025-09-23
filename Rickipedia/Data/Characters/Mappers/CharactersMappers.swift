//
//  CharactersMappers.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 23/9/25.
//

import Foundation

struct CharactersMapper {
    func map(_ response: CharactersResponseDTO) -> CharactersPage {
        CharactersPage(
            info: PageInfo(
                count: response.info.count,
                pages: response.info.pages,
                next: response.info.next,
                prev: response.info.prev
            ),
            results: response.results.map { map($0) }
        )
    }

    func map(_ dto: CharacterDTO) -> Character {
        Character(
            id: dto.id,
            name: dto.name,
            status: dto.status,
            species: dto.species,
            gender: dto.gender,
            origin: LocationReference(name: dto.origin?.name ?? "Unknown"),
            location: LocationReference(name: dto.location?.name ?? "Unknown"),
            imageURL: dto.image
        )
    }
}
