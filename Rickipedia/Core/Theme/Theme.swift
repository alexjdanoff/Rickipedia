//
//  Theme.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

import SwiftUI

struct Theme {
    let background: Color
    let row: Color
    let card: Color
    let textPrimary: Color
    let textSecondary: Color
    
    let brand = Color.Rickipedia.brand
    let ink = Color.Rickipedia.ink
    let accent = Color.Rickipedia.accent
    let statusAlive = Color.Rickipedia.alive
    let statusDead = Color.Rickipedia.dead
    let statusUnknown = Color.Rickipedia.unknown
}

extension Theme {
    static let light = Theme(
        background: .Rickipedia.bg,
        row: .Rickipedia.row,
        card: .Rickipedia.card,
        textPrimary: .Rickipedia.textPrimary,
        textSecondary: .Rickipedia.textSecondary
    )
    
    static let dark = Theme(
        background: .Rickipedia.bgDark,
        row: .Rickipedia.rowDark,
        card: .Rickipedia.cardDark,
        textPrimary: .Rickipedia.textPrimaryDark,
        textSecondary: .Rickipedia.textSecondaryDark
    )
}
