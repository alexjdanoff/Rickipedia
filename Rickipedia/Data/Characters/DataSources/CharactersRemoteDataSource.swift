//
//  CharactersRemoteDataSource.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 23/9/25.
//

import Foundation

protocol CharactersRemoteDataSource {
    func characters(page: Int, species: String?) async throws -> CharactersResponseDTO
    func character(id: Int) async throws -> CharacterDTO
}
