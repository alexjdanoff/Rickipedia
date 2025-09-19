//
//  ImageCacheEnvironment.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

import SwiftUI

private struct ImageCacheKey: EnvironmentKey {
    static let defaultValue: ImageCacheProtocol = ImageCache()
}

extension EnvironmentValues {
    var imageCache: ImageCacheProtocol {
        get { self[ImageCacheKey.self] }
        set { self[ImageCacheKey.self] = newValue }
    }
}
