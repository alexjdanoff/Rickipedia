//
//  CharactersRepositoryTests.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 18/9/25.
//

import XCTest
@testable import Rickipedia

final class CharactersRepositoryTests: XCTestCase {
    
    // MARK: - Mocks
    
    private final class RemoteMock: CharactersRemoteDataSource {
        private(set) var charactersCalls: [(page: Int, species: String?)] = []
        private(set) var characterCalls: [Int] = []
        
        var stubCharactersByKey: [String: CharactersResponseDTO] = [:]
        var stubCharacterByID: [Int: CharacterDTO] = [:]
        var stubErrorForList: Error?
        var stubErrorForDetails: Error?
        
        func characters(page: Int, species: String?) async throws -> CharactersResponseDTO {
            charactersCalls.append((page, species))
            if let e = stubErrorForList { throw e }
            let key = "page:\(page)|species:\(species ?? "all")"
            return stubCharactersByKey[key] ?? CharactersResponseDTO(info: InfoDTO(count: 0, pages: 0, next: nil, prev: nil), results: [])
        }
        
        func character(id: Int) async throws -> CharacterDTO {
            characterCalls.append(id)
            if let e = stubErrorForDetails { throw e }
            if let dto = stubCharacterByID[id] { return dto }
            throw NSError(domain: "RemoteMock", code: 404)
        }
    }
    
    private final class LocalMock: CharactersLocalDataSource {
        private(set) var cachedCharactersCalls: [(page: Int, species: String?)] = []
        private(set) var saveCharactersCalls: [(page: Int, species: String?, count: Int)] = []
        private(set) var cachedCharacterCalls: [Int] = []
        private(set) var saveCharacterCalls: [Int] = []
        
        var charactersByKey: [String: CharactersResponseDTO] = [:]
        var charactersSaveOps: [(String, CharactersResponseDTO)] = []
        var characterByID: [Int: CharacterDTO] = [:]
        
        func cachedCharacters(page: Int, species: String?) -> CharactersResponseDTO? {
            cachedCharactersCalls.append((page, species))
            let key = "page:\(page)|species:\(species ?? "all")"
            return charactersByKey[key]
        }
        
        func saveCharacters(page: Int, species: String?, dto: CharactersResponseDTO) {
            saveCharactersCalls.append((page, species, dto.results.count))
            let key = "page:\(page)|species:\(species ?? "all")"
            charactersByKey[key] = dto
        }
        
        func cachedCharacter(id: Int) -> CharacterDTO? {
            cachedCharacterCalls.append(id)
            return characterByID[id]
        }
        
        func saveCharacter(id: Int, dto: CharacterDTO) {
            saveCharacterCalls.append(id)
            characterByID[id] = dto
        }
    }
    
    // MARK: - Tests
    
    @MainActor
    func test_getCharacters_returnsFromCache_whenPresent() async throws {
        let remote = RemoteMock()
        let local = LocalMock()
        let repo = CharactersRepositoryImpl(remote: remote, local: local, mapper: CharactersMapper())
        
        let dto = CharactersResponseDTO(
            info: InfoDTO(count: 2, pages: 1, next: nil, prev: nil),
            results: [
                Fixtures.characterDTO(id: 1),
                Fixtures.characterDTO(id: 2)
            ]
        )
        local.charactersByKey["page:1|species:Human"] = dto
        
        let result = try await repo.getCharacters(page: 1, species: "Human")
        
        XCTAssertEqual(result.results.map(\.id), [1, 2])
        XCTAssertTrue(remote.charactersCalls.isEmpty)
        XCTAssertEqual(local.cachedCharactersCalls.count, 1)
        XCTAssertTrue(local.saveCharactersCalls.isEmpty)
    }
    
    @MainActor
    func test_getCharacters_fetchesFromRemote_andCaches_whenCacheMiss() async throws {
        let remote = RemoteMock()
        let local = LocalMock()
        let repo = CharactersRepositoryImpl(remote: remote, local: local, mapper: CharactersMapper())
        
        let dto = CharactersResponseDTO(
            info: InfoDTO(count: 2, pages: 1, next: nil, prev: nil),
            results: [
                Fixtures.characterDTO(id: 10),
                Fixtures.characterDTO(id: 11)
            ]
        )
        remote.stubCharactersByKey["page:2|species:Alien"] = dto
        
        let result = try await repo.getCharacters(page: 2, species: "Alien")
        
        XCTAssertEqual(result.results.map(\.id), [10, 11])
        XCTAssertEqual(remote.charactersCalls.count, 1)
        XCTAssertEqual(local.saveCharactersCalls.first?.count, 2)
    }
    
    @MainActor
    func test_getCharacter_returnsFromCache_whenPresent() async throws {
        let remote = RemoteMock()
        let local = LocalMock()
        let repo = CharactersRepositoryImpl(remote: remote, local: local, mapper: CharactersMapper())
        
        local.characterByID[7] = Fixtures.characterDTO(id: 7)
        
        let result = try await repo.getCharacter(id: 7)
        
        XCTAssertEqual(result.id, 7)
        XCTAssertTrue(remote.characterCalls.isEmpty)
        XCTAssertEqual(local.cachedCharacterCalls, [7])
        XCTAssertTrue(local.saveCharacterCalls.isEmpty)
    }
    
    @MainActor
    func test_getCharacter_fetchesFromRemote_andCaches_whenCacheMiss() async throws {
        let remote = RemoteMock()
        let local = LocalMock()
        let repo = CharactersRepositoryImpl(remote: remote, local: local, mapper: CharactersMapper())
        
        remote.stubCharacterByID[42] = Fixtures.characterDTO(id: 42)
        
        let result = try await repo.getCharacter(id: 42)
        
        XCTAssertEqual(result.id, 42)
        XCTAssertEqual(remote.characterCalls, [42])
        XCTAssertEqual(local.saveCharacterCalls, [42])
    }
}
