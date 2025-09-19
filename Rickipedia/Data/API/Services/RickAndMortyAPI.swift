//
//  RickAndMortyAPI.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

import Foundation
import Networking

protocol RickAndMortyAPIProtocol {
    func getCharacters(page: Int, species: String?) async throws -> [Character]
    func getCharacter(id: Int) async throws -> Character
}

final class RickAndMortyAPI: RickAndMortyAPIProtocol {
    private let client: APIClientProtocol
    
    init(apiClient: APIClientProtocol) {
        self.client = apiClient
    }
    
    func getCharacters(page: Int, species: String?) async throws -> [Character] {
        do {
            let response: CharactersResponseDTO = try await client.request(
                RickAndMortyEndpoint.characters(page: page, species: species)
            )
            return response.results.map(CharacterMapper.map)
        } catch let urlError as URLError {
            throw AppError.from(urlError)
        }
    }
    
    func getCharacter(id: Int) async throws -> Character {
        do {
            let dto: CharacterDTO = try await client.request(
                RickAndMortyEndpoint.character(id: id)
            )
            return CharacterMapper.map(dto: dto)
        } catch let urlError as URLError {
            throw AppError.from(urlError)
        }
    }
}
