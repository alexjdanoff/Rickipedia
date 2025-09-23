//
//  Character+Fixture.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 18/9/25.
//

import Foundation
@testable import Rickipedia

enum Fixtures {
    // Domain
    static func character(
        id: Int,
        name: String = "Name",
        status: String = "Alive",
        species: String = "Human",
        gender: String = "Male",
        origin: String = "Earth",
        location: String = "Earth",
        imageURL: String = "https://example.com/image.png"
    ) -> Character {
        Character(
            id: id,
            name: name,
            status: status,
            species: species,
            gender: gender,
            origin: LocationReference(name: origin),
            location: LocationReference(name: location),
            imageURL: imageURL
        )
    }
    
    // DTO
    static func characterDTO(
        id: Int,
        name: String = "Name",
        status: String = "Alive",
        species: String = "Human",
        gender: String = "Male",
        origin: String = "Earth",
        location: String = "Earth",
        image: String = "https://example.com/image.png"
    ) -> CharacterDTO {
        CharacterDTO(
            id: id,
            name: name,
            status: status,
            species: species,
            gender: gender,
            image: image,
            origin: LocationDTO(name: origin),
            location: LocationDTO(name: location)
        )
    }
    
    // Placeholders
    static func placeholderCharacter(
        id: Int = 1,
        name: String = "Placeholder"
    ) -> Character {
        Character(
            id: id,
            name: name,
            status: "",
            species: "",
            gender: "",
            origin: LocationReference(name: ""),
            location: LocationReference(name: ""),
            imageURL: ""
        )
    }
}

