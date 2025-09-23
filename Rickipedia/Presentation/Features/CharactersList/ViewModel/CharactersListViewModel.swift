//
//  CharactersListViewModel.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

import Foundation
import Combine

@MainActor
final class CharactersListViewModel: ObservableObject {
    
    private let getCharactersUseCase: GetCharactersUseCase
    
    @Published private(set) var items: [Character] = []
    @Published var searchQuery: String = ""
    @Published var selectedSpecies: SpeciesFilter = .all
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private var currentPage = 1
    private var canLoadMore = true
    private var hasLoaded = false
    
    var filteredItems: [Character] {
        guard !searchQuery.isEmpty else { return items }
        return items.filter { $0.name.localizedCaseInsensitiveContains(searchQuery) }
    }
    
    init(getCharactersUseCase: GetCharactersUseCase) {
        self.getCharactersUseCase = getCharactersUseCase
    }
    
    func ensureFirstLoad() async {
        guard !hasLoaded else { return }
        hasLoaded = true
        await loadFirstPage()
    }
    
    func loadFirstPage() async {
        currentPage = 1
        canLoadMore = true
        items = []
        await loadPage(page: currentPage)
    }
    
    func loadNextPageIfNeeded(currentItem: Character?) async {
        guard let currentItem else { return }
        guard !isLoading else { return }
        
        let thresholdIndex = items.index(items.endIndex, offsetBy: -5)
        if items.firstIndex(where: { $0.id == currentItem.id }) == thresholdIndex {
            await loadPage(page: currentPage + 1)
        }
    }
    
    private func loadPage(page: Int) async {
        guard !isLoading, canLoadMore else { return }
        isLoading = true
        defer { isLoading = false }
        
        do {
            let characters = try await getCharactersUseCase.execute(
                page: page,
                species: selectedSpecies.apiValue
            )
            
            if characters.isEmpty {
                canLoadMore = false
            } else {
                if page == 1 {
                    items = characters
                } else {
                    items.append(contentsOf: characters)
                }
                currentPage = page
            }
        } catch {
            if let appError = error as? AppError {
                if case .notFound = appError {
                    canLoadMore = false
                } else {
                    errorMessage = appError.localizedDescription
                }
            } else {
                errorMessage = error.localizedDescription
            }
        }
    }
}
