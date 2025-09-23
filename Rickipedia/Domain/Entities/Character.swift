//
//  Character.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

struct Character: Identifiable, Equatable, Hashable {
    let id: Int
    let name: String
    let status: String
    let species: String
    let gender: String
    let origin: LocationReference
    let location: LocationReference
    let imageURL: String
}

struct LocationReference: Equatable, Hashable {
    let name: String
}

extension Character {
    var isPlaceholder: Bool {
        imageURL.isEmpty && status.isEmpty && species.isEmpty && gender.isEmpty
    }
}
