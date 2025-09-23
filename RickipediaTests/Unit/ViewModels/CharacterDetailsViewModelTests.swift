//
//  CharacterDetailsViewModelTests.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 18/9/25.
//

import XCTest
@testable import Rickipedia

@MainActor
final class CharacterDetailsViewModelTests: XCTestCase {
    
    // MARK: - Mock
    
    private final class CharactersRepositoryMock: CharactersRepository {
        var invokedGetCharacter = false
        var invokedID: Int?
        
        var stubbedCharacter: Character?
        var stubbedError: Error?
        
        func getCharacters(page: Int, species: String?) async throws -> CharactersPage {
            return CharactersPage(
                info: PageInfo(count: 0, pages: 0, next: nil, prev: nil),
                results: []
            )
        }
        
        func getCharacter(id: Int) async throws -> Character {
            invokedGetCharacter = true
            invokedID = id
            
            if let error = stubbedError {
                throw error
            }
            if let character = stubbedCharacter {
                return character
            }
            fatalError("stubbedCharacter или stubbedError должны быть заданы")
        }
    }
    
    // MARK: - Tests
    
    func test_loadDetails_updatesCharacterOnSuccess() async throws {
        // given
        let repo = CharactersRepositoryMock()
        let expected = Fixtures.character(id: 1, name: "Rick")
        repo.stubbedCharacter = expected
        let useCase = GetCharacterDetailsUseCase(repository: repo)
        let sut = CharacterDetailsViewModel(
            character: Fixtures.placeholderCharacter(),
            getCharacterDetailsUseCase: useCase
        )
        
        // when
        await sut.loadDetails()
        
        // then
        XCTAssertTrue(repo.invokedGetCharacter)
        XCTAssertEqual(repo.invokedID, 1)
        XCTAssertEqual(sut.character, expected)
        XCTAssertNil(sut.errorMessage)
    }
    
    func test_loadDetails_setsErrorMessage_whenPlaceholderAndFails() async {
        // given
        enum TestError: Error { case failed }
        let repo = CharactersRepositoryMock()
        repo.stubbedError = TestError.failed
        let useCase = GetCharacterDetailsUseCase(repository: repo)
        let sut = CharacterDetailsViewModel(
            character: Fixtures.placeholderCharacter(),
            getCharacterDetailsUseCase: useCase
        )
        
        // when
        await sut.loadDetails()
        
        // then
        XCTAssertTrue(repo.invokedGetCharacter)
        XCTAssertNotNil(sut.errorMessage)
    }
    
    func test_loadDetails_doesNotSetErrorMessage_whenCharacterNotPlaceholder() async {
        // given
        enum TestError: Error { case failed }
        let repo = CharactersRepositoryMock()
        repo.stubbedError = TestError.failed
        let useCase = GetCharacterDetailsUseCase(repository: repo)
        let sut = CharacterDetailsViewModel(
            character: Fixtures.character(id: 1, name: "Rick"),
            getCharacterDetailsUseCase: useCase
        )
        
        // when
        await sut.loadDetails()
        
        // then
        XCTAssertTrue(repo.invokedGetCharacter)
        XCTAssertNil(sut.errorMessage)
    }
    
    func test_loadDetails_doesNotCallRepositoryTwice_ifAlreadyLoading() async {
        // given
        let repo = CharactersRepositoryMock()
        let expected = Fixtures.character(id: 1, name: "Rick")
        repo.stubbedCharacter = expected
        let useCase = GetCharacterDetailsUseCase(repository: repo)
        let sut = CharacterDetailsViewModel(
            character: Fixtures.placeholderCharacter(),
            getCharacterDetailsUseCase: useCase
        )
        
        // when
        await withTaskGroup(of: Void.self) { group in
            group.addTask { await sut.loadDetails() }
            group.addTask { await sut.loadDetails() }
        }
        
        // then
        XCTAssertEqual(repo.invokedGetCharacter, true)
        XCTAssertEqual(repo.invokedID, 1)
    }
}
