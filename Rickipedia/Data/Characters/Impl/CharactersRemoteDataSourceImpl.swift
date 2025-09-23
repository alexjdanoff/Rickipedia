//
//  CharactersRemoteDataSourceImpl.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 23/9/25.
//

import Foundation
import Networking

final class CharactersRemoteDataSourceImpl: CharactersRemoteDataSource {
    private let client: APIClientProtocol

    init(client: APIClientProtocol) {
        self.client = client
    }

    func characters(page: Int, species: String?) async throws -> CharactersResponseDTO {
        do {
            return try await client.request(
                RickAndMortyEndpoint.characters(page: page, species: species)
            )
        } catch let urlError as URLError {
            throw AppError.from(urlError)
        }
    }

    func character(id: Int) async throws -> CharacterDTO {
        do {
            return try await client.request(
                RickAndMortyEndpoint.character(id: id)
            )
        } catch let urlError as URLError {
            throw AppError.from(urlError)
        }
    }
}
