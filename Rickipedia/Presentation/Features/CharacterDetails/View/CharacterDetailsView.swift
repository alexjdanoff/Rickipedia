//
//  CharacterDetailsView.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

import SwiftUI

struct CharacterDetailsView: View {
    
    @StateObject var viewModel: CharacterDetailsViewModel
    
    @Environment(\.theme) private var theme
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                characterImageView
                detailsView
            }
            .padding(.horizontal, 16)
        }
        .background(theme.background)
        .navigationTitle(viewModel.character.name)
        .task {
            await viewModel.loadDetails()
        }
        .refreshable {
            await viewModel.loadDetails()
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
 
private extension CharacterDetailsView {
    var characterImageView: some View {
        ZStack(alignment: .bottomTrailing) {
            CachedAsyncImage(
                url: URL(string: viewModel.character.imageURL),
                size: CGSize(
                    width: UIScreen.main.bounds.width - 32,
                    height: UIScreen.main.bounds.width - 32
                ),
                shape: .rectangle(cornerRadius: 20)
            )
            .shadow(radius: 4, y: 2)
            
            StatusBadgeView(
                statusText: viewModel.character.status
            )
            .padding(12)
        }
    }
}

private extension CharacterDetailsView {
    var detailsView: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Character Info")
                .font(.headline)
                .foregroundStyle(theme.textPrimary)
                .padding(.bottom, 4)
            
            VStack(spacing: 12) {
                DetailRowView(
                    icon: "person.fill",
                    title: "Species",
                    value: viewModel.character.species
                )
                DetailRowView(
                    icon: "figure.stand",
                    title: "Gender",
                    value: viewModel.character.gender
                )
                DetailRowView(
                    icon: "globe",
                    title: "Origin",
                    value: viewModel.character.origin.name
                )
                DetailRowView(
                    icon: "mappin.and.ellipse",
                    title: "Location",
                    value: viewModel.character.location.name
                )
            }
            .padding(16)
            .background(theme.card)
            .clipShape(
                RoundedRectangle(
                    cornerRadius: 16,
                    style: .continuous
                )
            )
            .shadow(radius: 4, y: 2)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    let container = DIContainer()
    let sampleCharacter = Character(
        id: 1,
        name: "Rick Sanchez",
        status: "Alive",
        species: "Human",
        gender: "Male",
        origin: .init(name: "Earth (C-137)"),
        location: .init(name: "Citadel of Ricks"),
        imageURL: "https://rickandmortyapi.com/api/character/avatar/1.jpeg"
    )
    let vm = CharacterDetailsViewModel(
        character: sampleCharacter,
        getCharacterDetailsUseCase: container.getCharacterDetailsUseCase
    )
    
    NavigationStack {
        CharacterDetailsView(viewModel: vm)
    }
    .environment(\.theme, .light)
}
