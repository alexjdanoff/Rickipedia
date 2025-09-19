//
//  CharacterStatusUI.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 18/9/25.
//

import SwiftUI

enum CharacterStatusUI {
    case alive, dead, unknown
    
    init(raw: String) {
        switch raw.lowercased() {
        case "alive": self = .alive
        case "dead": self = .dead
        default: self = .unknown
        }
    }
    
    var displayText: String {
        switch self {
        case .alive: return "Alive".localized
        case .dead: return "Dead".localized
        case .unknown: return "Unknown".localized
        }
    }
    
    func backgroundColor(theme: Theme) -> Color {
        switch self {
        case .alive: return theme.statusAlive
        case .dead: return theme.statusDead
        case .unknown: return theme.statusUnknown
        }
    }
}
