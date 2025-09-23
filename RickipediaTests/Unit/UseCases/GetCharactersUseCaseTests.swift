//
//  GetCharactersUseCaseTests.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 18/9/25.
//

import XCTest
@testable import Rickipedia

final class GetCharactersUseCaseTests: XCTestCase {
    
    private func makePage(_ characters: [Character]) -> CharactersPage {
        CharactersPage(
            info: PageInfo(count: characters.count, pages: 1, next: nil, prev: nil),
            results: characters
        )
    }
    
    func test_execute_returnsCharacters_andPassesParams() async throws {
        // given
        let repo = CharactersRepositoryMock()
        let expected = [
            Fixtures.character(id: 1, name: "Rick Sanchez"),
            Fixtures.character(id: 2, name: "Morty Smith")
        ]
        let key = "page:2|species:Human"
        repo.stubCharactersByKey[key] = makePage(expected)
        
        let sut: GetCharactersUseCase = await MainActor.run {
            GetCharactersUseCase(repository: repo)
        }
        
        // when
        let result = try await sut.execute(page: 2, species: "Human")
        
        // then
        XCTAssertEqual(result, expected)
        XCTAssertEqual(result.count, 2)
        
        XCTAssertEqual(repo.invokedGetCharactersParams.count, 1)
        XCTAssertEqual(repo.invokedGetCharactersParams.first?.page, 2)
        XCTAssertEqual(repo.invokedGetCharactersParams.first?.species, "Human")
    }
    
    func test_execute_propagatesError() async {
        // given
        enum TestError: Error { case failed }
        let repo = CharactersRepositoryMock()
        repo.stubErrorForGetCharacters = TestError.failed
        
        let sut: GetCharactersUseCase = await MainActor.run {
            GetCharactersUseCase(repository: repo)
        }
        
        // when / then
        await XCTAssertThrowsErrorAsync(try await sut.execute(page: 1, species: nil)) { error in
            XCTAssertTrue(error is TestError)
        }
        
        XCTAssertEqual(repo.invokedGetCharactersParams.count, 1)
        XCTAssertEqual(repo.invokedGetCharactersParams.first?.page, 1)
        XCTAssertNil(repo.invokedGetCharactersParams.first?.species)
    }
}
