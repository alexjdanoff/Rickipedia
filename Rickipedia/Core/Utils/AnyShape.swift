//
//  AnyShape.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 18/9/25.
//

import SwiftUI

struct AnyShape: Shape, Sendable {
    private let _path: @Sendable (CGRect) -> Path
    
    init<S: Shape>(_ shape: S) where S: Sendable {
        self._path = { rect in
            shape.path(in: rect)
        }
    }
    
    func path(in rect: CGRect) -> Path {
        _path(rect)
    }
}
