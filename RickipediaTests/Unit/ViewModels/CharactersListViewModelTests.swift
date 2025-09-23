//
//  CharactersListViewModelTests.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 18/9/25.
//

import XCTest
@testable import Rickipedia

@MainActor
final class CharactersListViewModelTests: XCTestCase {
    
    private func makeSUT(
        repo: CharactersRepositoryMock? = nil
    ) -> (CharactersListViewModel, CharactersRepositoryMock) {
        let repo = repo ?? CharactersRepositoryMock()
        let useCase = GetCharactersUseCase(repository: repo)
        let vm = CharactersListViewModel(getCharactersUseCase: useCase)
        return (vm, repo)
    }
    
    private func makePage(_ characters: [Character]) -> CharactersPage {
        CharactersPage(
            info: PageInfo(count: characters.count, pages: 1, next: nil, prev: nil),
            results: characters
        )
    }
    
    func test_loadFirstPage_success_setsItems() async throws {
        // given
        let (vm, repo) = makeSUT()
        repo.stubCharactersByKey["page:1|species:nil"] = makePage([
            Fixtures.character(id: 1, name: "Rick Sanchez"),
            Fixtures.character(id: 2, name: "Morty Smith")
        ])
        
        // when
        await vm.loadFirstPage()
        
        // then
        XCTAssertEqual(vm.items.map(\.id), [1, 2])
        XCTAssertNil(vm.errorMessage)
    }
    
    func test_loadFirstPage_failure_setsErrorMessage() async {
        // given
        let (vm, repo) = makeSUT()
        repo.stubErrorForGetCharacters = AppError.network
        
        // when
        await vm.loadFirstPage()
        
        // then
        XCTAssertTrue(vm.items.isEmpty)
        XCTAssertNotNil(vm.errorMessage)
    }
    
    func test_pagination_appendsSecondPageOnThreshold() async throws {
        // given
        let (vm, repo) = makeSUT()
        repo.stubCharactersByKey["page:1|species:nil"] = makePage((1...10).map { Fixtures.character(id: $0) })
        repo.stubCharactersByKey["page:2|species:nil"] = makePage((11...15).map { Fixtures.character(id: $0) })
        
        // when
        await vm.loadFirstPage()
        let thresholdItem = vm.items[vm.items.index(vm.items.endIndex, offsetBy: -5)]
        await vm.loadNextPageIfNeeded(currentItem: thresholdItem)
        
        // then
        XCTAssertEqual(vm.items.last?.id, 15)
    }
    
    func test_loadFirstPage_withSpecies_passesSpecies() async throws {
        // given
        let (vm, repo) = makeSUT()
        vm.selectedSpecies = .human
        repo.stubCharactersByKey["page:1|species:Human"] = makePage([
            Fixtures.character(id: 1)
        ])
        
        // when
        await vm.loadFirstPage()
        
        // then
        XCTAssertEqual(vm.items.count, 1)
        XCTAssertEqual(repo.invokedGetCharactersParams.first?.species, "Human")
    }
}
