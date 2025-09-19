//
//  StatusBadgeView.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 18/9/25.
//

import SwiftUI

struct StatusBadgeView: View {
    
    let statusText: String
    @Environment(\.theme) private var theme
    
    var body: some View {
        let status = CharacterStatusUI(raw: statusText)
        
        Text(status.displayText)
            .font(.caption.weight(.semibold))
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(status.backgroundColor(theme: theme))
            .foregroundStyle(.white)
            .clipShape(Capsule())
            .shadow(radius: 2, y: 1)
    }
}

#Preview {
    StatusBadgeView(statusText: "Alive")
}
