//
//  URLCacheConfigurator.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 23/9/25.
//

import Foundation

enum URLCacheConfigurator {
    static func configureShared(memoryMB: Int = 64, diskMB: Int = 512) {
        let cache = URLCache(
            memoryCapacity: memoryMB * 1024 * 1024,
            diskCapacity: diskMB * 1024 * 1024
        )
        URLCache.shared = cache
    }
}
