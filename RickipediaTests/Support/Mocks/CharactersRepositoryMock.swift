//
//  CharactersRepositoryMock.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 18/9/25.
//

import XCTest
@testable import Rickipedia

final class CharactersRepositoryMock: CharactersRepository {
    // MARK: - Tracing
    private(set) var invokedGetCharactersParams: [(page: Int, species: String?)] = []
    private(set) var invokedGetCharacterIDs: [Int] = []
    
    // MARK: - Stubs
    // key = "page:\(page)|species:\(species ?? "nil")"
    var stubCharactersByKey: [String: CharactersPage] = [:]
    var stubCharacterByID: [Int: Character] = [:]
    
    var stubErrorForGetCharacters: Error?
    var stubErrorForGetCharacter: Error?

    // MARK: - CharactersRepository
    func getCharacters(page: Int, species: String?) async throws -> CharactersPage {
        invokedGetCharactersParams.append((page, species))
        
        if let error = stubErrorForGetCharacters {
            throw error
        }
        let key = "page:\(page)|species:\(species ?? "nil")"
        if let pageStub = stubCharactersByKey[key] {
            return pageStub
        }
        
        return CharactersPage(
            info: PageInfo(count: 0, pages: 0, next: nil, prev: nil),
            results: []
        )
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
