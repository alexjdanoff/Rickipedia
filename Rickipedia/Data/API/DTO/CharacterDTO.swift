//
//  CharacterDTO.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

struct CharacterDTO: Codable {
    let id: Int
    let name: String
    let status: String
    let species: String
    let gender: String
    let origin: LocationReferenceDTO
    let location: LocationReferenceDTO
    let image: String
}

struct LocationReferenceDTO: Codable {
    let name: String
    let url: String
}
