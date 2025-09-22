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
    
    private final class APIMock: RickAndMortyAPIProtocol {
        // tracing
        private(set) var getCharactersCalls: [(page: Int, species: String?)] = []
        private(set) var getCharacterCalls: [Int] = []
        
        // stubs
        // key = "page:\(page)|species:\(species ?? "all")"
        var stubCharactersByKey: [String: [Character]] = [:]
        var stubCharacterByID: [Int: Character] = [:]
        
        var stubErrorForList: Error?
        var stubErrorForDetails: Error?
        
        func getCharacters(page: Int, species: String?) async throws -> [Character] {
            getCharactersCalls.append((page, species))
            if let e = stubErrorForList { throw e }
            let key = "page:\(page)|species:\(species ?? "all")"
            return stubCharactersByKey[key] ?? []
        }
        
        func getCharacter(id: Int) async throws -> Character {
            getCharacterCalls.append(id)
            if let e = stubErrorForDetails { throw e }
            if let item = stubCharacterByID[id] { return item }
            throw NSError(domain: "APIMock", code: 404)
        }
    }
    
    private final class CacheMock: CharactersCacheDataSourceProtocol {
        // tracing
        private(set) var getCharactersKeys: [String] = []
        private(set) var saveCharactersOps: [(key: String, count: Int)] = []
        private(set) var getCharacterKeys: [String] = []
        private(set) var saveCharacterKeys: [String] = []
        
        // storage
        var charactersByKey: [String: [Character]] = [:]
        var characterByKey: [String: Character] = [:]
        
        func getCharacters(forKey key: String) -> [Character]? {
            getCharactersKeys.append(key)
            return charactersByKey[key]
        }
        
        func saveCharacters(_ characters: [Character], forKey key: String) {
            saveCharactersOps.append((key, characters.count))
            charactersByKey[key] = characters
        }
        
        func getCharacter(forKey key: String) -> Character? {
            getCharacterKeys.append(key)
            return characterByKey[key]
        }
        
        func saveCharacter(_ character: Character, forKey key: String) {
            saveCharacterKeys.append(key)
            characterByKey[key] = character
        }
    }
    
    // MARK: - getCharacters
    
    func test_getCharacters_returnsFromCache_whenPresent() async throws {
        // given
        let api = APIMock()
        let cache = CacheMock()
        let repo: CharactersRepositoryImpl = await MainActor.run {
            CharactersRepositoryImpl(api: api, cacheDataSource: cache)
        }
        
        let key = "characters_page_1_species_Human"
        let cached = [Fixtures.character(id: 1), Fixtures.character(id: 2)]
        cache.charactersByKey[key] = cached
        
        // when
        let result = try await repo.getCharacters(page: 1, species: "Human")
        
        // then
        XCTAssertEqual(result, cached)
        XCTAssertTrue(api.getCharactersCalls.isEmpty)
        XCTAssertEqual(cache.getCharactersKeys, [key])
        XCTAssertTrue(cache.saveCharactersOps.isEmpty)
    }
    
    func test_getCharacters_fetchesFromAPI_andCaches_whenCacheMiss() async throws {
        // given
        let api = APIMock()
        let cache = CacheMock()
        let repo: CharactersRepositoryImpl = await MainActor.run {
            CharactersRepositoryImpl(api: api, cacheDataSource: cache)
        }
        
        let page = 2
        let species: String? = "Alien"
        let key = "characters_page_\(page)_species_\(species!)"
        
        let apiItems = [Fixtures.character(id: 10), Fixtures.character(id: 11)]
        api.stubCharactersByKey["page:\(page)|species:\(species ?? "all")"] = apiItems
        
        // when
        let result = try await repo.getCharacters(page: page, species: species)
        
        // then
        XCTAssertEqual(result, apiItems)
        
        XCTAssertEqual(api.getCharactersCalls.count, 1)
        XCTAssertEqual(api.getCharactersCalls.first?.page, page)
        XCTAssertEqual(api.getCharactersCalls.first?.species, species)
        
        XCTAssertEqual(cache.getCharactersKeys, [key])
        XCTAssertEqual(cache.saveCharactersOps.map(\.key), [key])
        XCTAssertEqual(cache.saveCharactersOps.first?.count, apiItems.count)
        
        XCTAssertEqual(cache.charactersByKey[key], apiItems)
    }
    
    func test_getCharacters_propagatesAPIError_whenCacheMiss() async {
        // given
        enum TestError: Error { case network }
        let api = APIMock()
        api.stubErrorForList = TestError.network
        
        let cache = CacheMock()
        let repo: CharactersRepositoryImpl = await MainActor.run {
            CharactersRepositoryImpl(api: api, cacheDataSource: cache)
        }
        
        // when / then
        await XCTAssertThrowsErrorAsync(try await repo.getCharacters(page: 1, species: nil)) { error in
            XCTAssertTrue(error is TestError)
        }
        
        XCTAssertEqual(cache.getCharactersKeys, ["characters_page_1_species_all"])
        XCTAssertTrue(cache.saveCharactersOps.isEmpty)
    }
    
    // MARK: - getCharacter(id:)
    @MainActor
    func test_getCharacter_returnsFromCache_whenPresent() async throws {
        // given
        let api = APIMock()
        let cache = CacheMock()
        let repo = CharactersRepositoryImpl(api: api, cacheDataSource: cache)
        
        let key = "character_7"
        let cached = Fixtures.character(id: 7)
        cache.characterByKey[key] = cached
        
        // when
        let result = try await repo.getCharacter(id: 7)
        
        // then
        XCTAssertEqual(result, cached)
        XCTAssertTrue(api.getCharacterCalls.isEmpty)
        XCTAssertEqual(cache.getCharacterKeys, [key])
        XCTAssertTrue(cache.saveCharacterKeys.isEmpty)
    }
    
    @MainActor
    func test_getCharacter_fetchesFromAPI_andCaches_whenCacheMiss() async throws {
        // given
        let api = APIMock()
        let cache = CacheMock()
        let repo = CharactersRepositoryImpl(api: api, cacheDataSource: cache)
        
        let id = 42
        let key = "character_\(id)"
        let apiItem = Fixtures.character(id: id, name: "Birdperson")
        api.stubCharacterByID[id] = apiItem
        
        // when
        let result = try await repo.getCharacter(id: id)
        
        // then
        XCTAssertEqual(result, apiItem)
        XCTAssertEqual(api.getCharacterCalls, [id])
        XCTAssertEqual(cache.getCharacterKeys, [key])
        XCTAssertEqual(cache.saveCharacterKeys, [key])
        XCTAssertEqual(cache.characterByKey[key], apiItem)
    }
    
    func test_getCharacter_propagatesAPIError_whenCacheMiss() async {
        // given
        enum TestError: Error { case network }
        let api = APIMock()
        api.stubErrorForDetails = TestError.network
        
        let cache = CacheMock()
        let repo: CharactersRepositoryImpl = await MainActor.run {
            CharactersRepositoryImpl(api: api, cacheDataSource: cache)
        }
        
        // when / then
        await XCTAssertThrowsErrorAsync(try await repo.getCharacter(id: 99)) { error in
            XCTAssertTrue(error is TestError)
        }
        
        XCTAssertEqual(cache.getCharacterKeys, ["character_99"])
        XCTAssertTrue(cache.saveCharacterKeys.isEmpty)
    }
}
