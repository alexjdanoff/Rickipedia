//
//  Character+Fixture.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 18/9/25.
//

@testable import Rickipedia

enum Fixtures {
    static func character(
        id: Int = 1,
        name: String = "Rick Sanchez",
        status: String = "Alive",
        species: String = "Human",
        gender: String = "Male",
        origin: String = "Earth (C-137)",
        location: String = "Citadel of Ricks",
        imageURL: String = "https://rickandmortyapi.com/api/character/avatar/1.jpeg"
    ) -> Character {
        Character(
            id: id,
            name: name,
            status: status,
            species: species,
            gender: gender,
            origin: .init(name: origin),
            location: .init(name: location),
            imageURL: imageURL
        )
    }
    
    static func placeholderCharacter(id: Int = 1) -> Character {
        Character(
            id: id,
            name: "",
            status: "",
            species: "",
            gender: "",
            origin: .init(name: ""),
            location: .init(name: ""),
            imageURL: ""
        )
    }
}
