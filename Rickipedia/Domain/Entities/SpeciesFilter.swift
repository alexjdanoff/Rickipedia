//
//  SpeciesFilter.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 18/9/25.
//

enum SpeciesFilter: String, CaseIterable, Identifiable {
    case all = "All"
    case human = "Human"
    case alien = "Alien"
    case humanoid = "Humanoid"
    case poopybutthole = "Poopybutthole"
    case mythologicalCreature = "Mythological Creature"
    case animal = "Animal"
    case robot = "Robot"
    case cronenberg = "Cronenberg"
    case disease = "Disease"
    
    var id: String { rawValue }
    
    var apiValue: String? {
        self == .all ? nil : rawValue
    }
}
