//
//  CharactersListView.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

import SwiftUI

struct CharactersListView: View {
    
    @StateObject var viewModel: CharactersListViewModel
    let coordinator: AppCoordinator
    
    @Environment(\.theme) private var theme
    @State private var showFilters = false
    
    var body: some View {
        List {
            ForEach(viewModel.filteredItems, id: \.id) { character in
                characterItemView(character)
            }
        }
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
        .background(theme.background)
        .navigationTitle("Characters")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    showFilters = true
                } label: {
                    HStack {
                        Image(systemName: "line.3.horizontal.decrease.circle")
                            .foregroundStyle(theme.brand)
                     
                        Text("Filters".localized)
                            .font(.callout)
                    }
                }
                
            }
        }
        .searchable(
            text: $viewModel.searchQuery,
            placement: .navigationBarDrawer(displayMode: .automatic)
        )
        .task {
            await viewModel.loadFirstPage()
        }
        .refreshable {
            await viewModel.loadFirstPage()
        }
        .sheet(isPresented: $showFilters) {
            CharactersFiltersView(
                selectedSpecies: $viewModel.selectedSpecies,
                isPresented: $showFilters
            ) {
                Task { await viewModel.loadFirstPage() }
            }
        }
        .alert("Error", isPresented: Binding(
            get: { viewModel.errorMessage != nil },
            set: { if !$0 { viewModel.errorMessage = nil } }
        )) {
            Button("OK") { viewModel.errorMessage = nil }
        } message: {
            Text(viewModel.errorMessage ?? "")
        }
    }
}

private extension CharactersListView {
    func characterItemView(_ character: Character) -> some View {
        Button {
            coordinator.push(.characterDetails(character))
        } label: {
            HStack(spacing: 12) {
                CachedAsyncImage(
                    url: URL(string: character.imageURL)
                )
                
                VStack(alignment: .leading) {
                    Text(character.name)
                        .font(.headline)
                        .foregroundStyle(theme.textPrimary)
                    
                    Text(character.species)
                        .font(.subheadline)
                        .foregroundStyle(theme.textSecondary)
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundStyle(theme.brand)
            }
        }
        .listRowBackground(theme.row)
        .onAppear {
            Task {
                await viewModel.loadNextPageIfNeeded(
                    currentItem: character
                )
            }
        }
    }
}

#Preview {
    let container = DIContainer()
    let coordinator = AppCoordinator(container: container)
    let vm = CharactersListViewModel(
        getCharactersUseCase: container.getCharactersUseCase
    )
    
    NavigationStack {
        CharactersListView(
            viewModel: vm,
            coordinator: coordinator
        )
    }
    .environment(\.theme, .light)
}
