//
//  DetailRowView.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 18/9/25.
//

import SwiftUI

struct DetailRowView: View {
    
    let icon: String
    let title: String
    let value: String
    
    @Environment(\.theme) private var theme
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .foregroundStyle(theme.accent)
                .frame(width: 20, alignment: .center)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title.localized.uppercased())
                    .font(.caption2.weight(.semibold))
                    .foregroundStyle(theme.textSecondary)
                Text(value)
                    .font(.body)
                    .foregroundStyle(theme.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            
            Spacer()
        }
    }
}

#Preview {
    DetailRowView(
        icon: "mappin.and.ellipse",
        title: "Location",
        value: "Citadel of Ricks"
    )
}
