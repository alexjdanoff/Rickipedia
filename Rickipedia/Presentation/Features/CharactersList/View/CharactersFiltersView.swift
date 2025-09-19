//
//  CharactersFiltersView.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 18/9/25.
//

import SwiftUI

struct CharactersFiltersView: View {
    
    @Binding var selectedSpecies: SpeciesFilter
    @Binding var isPresented: Bool
    let applyFilters: () -> Void
    
    @Environment(\.theme) private var theme
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Species") {
                    Picker("Species", selection: $selectedSpecies) {
                        ForEach(SpeciesFilter.allCases) { species in
                            Text(species.rawValue.localized).tag(species)
                        }
                    }
                }
            }
            .navigationTitle("Filters")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Apply") {
                        applyFilters()
                        isPresented = false
                    }
                    .foregroundStyle(theme.brand)
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        isPresented = false
                    }
                    .foregroundStyle(theme.brand)
                }
            }
        }
    }
}

#Preview {
    CharactersFiltersView(
        selectedSpecies: .constant(.all),
        isPresented: .constant(true),
        applyFilters: {}
    )
}
