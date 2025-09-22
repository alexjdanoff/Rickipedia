//
//  GetCharacterDetailsUseCaseTests.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 18/9/25.
//

import XCTest
@testable import Rickipedia

final class GetCharacterDetailsUseCaseTests: XCTestCase {

    func test_execute_returnsCharacter_andRequestsByID() async throws {
        // given
        let repo = CharactersRepositoryMock()
        let expected = Fixtures.character(
            id: 1,
            name: "Rick Sanchez",
            origin: "Earth (C-137)",
            location: "Citadel of Ricks"
        )
        repo.stubCharacterByID[1] = expected
        
        let sut: GetCharacterDetailsUseCase = await MainActor.run {
            GetCharacterDetailsUseCase(repository: repo)
        }
        
        // when
        let result = try await sut.execute(id: 1)
        
        // then
        let resultID: Int = await MainActor.run { result.id }
        XCTAssertEqual(resultID, 1)
        
        XCTAssertEqual(repo.invokedGetCharacterIDs, [1])
    }
    
    func test_execute_propagatesError() async {
        // given
        enum TestError: Error { case failed }
        let repo = CharactersRepositoryMock()
        repo.stubErrorForGetCharacter = TestError.failed
        
        let sut: GetCharacterDetailsUseCase = await MainActor.run {
            GetCharacterDetailsUseCase(repository: repo)
        }
        
        // when / then
        await XCTAssertThrowsErrorAsync(try await sut.execute(id: 42)) { error in
            XCTAssertTrue(error is TestError)
        }
        
        XCTAssertEqual(repo.invokedGetCharacterIDs, [42])
    }
}
