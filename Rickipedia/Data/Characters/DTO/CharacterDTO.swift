//
//  CharacterDTO.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 23/9/25.
//

import Foundation

struct CharacterDTO: Codable {
    let id: Int
    let name: String
    let status: String
    let species: String
    let gender: String
    let image: String
    let origin: LocationDTO?
    let location: LocationDTO?
}

struct LocationDTO: Codable {
    let name: String
}
