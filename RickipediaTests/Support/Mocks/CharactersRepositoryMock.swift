//
//  CharactersRepositoryMock.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 18/9/25.
//

import XCTest
@testable import Rickipedia

@MainActor
final class CharactersRepositoryMock: CharactersRepository {
    // MARK: - Tracing
    private(set) var invokedGetCharactersParams: [(page: Int, species: String?)] = []
    private(set) var invokedGetCharacterIDs: [Int] = []
    
    // MARK: - Stubs
    // key = "page:\(page)|species:\(species ?? "nil")"
    var stubCharactersByKey: [String: [Character]] = [:]
    var stubCharacterByID: [Int: Character] = [:]
    
    var stubErrorForGetCharacters: Error?
    var stubErrorForGetCharacter: Error?

    // MARK: - CharactersRepository
    func getCharacters(page: Int, species: String?) async throws -> [Character] {
        invokedGetCharactersParams.append((page, species))
        
        if let error = stubErrorForGetCharacters {
            throw error
        }
        let key = "page:\(page)|species:\(species ?? "nil")"
        if let items = stubCharactersByKey[key] {
            return items
        }
        
        return []
    }
    
    func getCharacter(id: Int) async throws -> Character {
        invokedGetCharacterIDs.append(id)
        
        if let error = stubErrorForGetCharacter {
            throw error
        }
        if let character = stubCharacterByID[id] {
            return character
        }
        
        throw NSError(domain: "CharactersRepositoryMock", code: 404)
    }
}
