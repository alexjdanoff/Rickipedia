//
//  ImageCache.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

import SwiftUI

protocol ImageCacheProtocol {
    func get(forKey key: String) -> UIImage?
    func set(_ image: UIImage, forKey key: String)
    func remove(forKey key: String)
    func clear()
}

final class ImageCache: ImageCacheProtocol {
    private let cache = NSCache<NSString, UIImage>()
    
    init(limitMB: Int = 100) {
        cache.totalCostLimit = limitMB * 1024 * 1024
    }
    
    func get(forKey key: String) -> UIImage? {
        cache.object(forKey: key as NSString)
    }
    
    func set(_ image: UIImage, forKey key: String) {
        let cost = image.pngData()?.count ?? 0
        cache.setObject(image, forKey: key as NSString, cost: cost)
    }
    
    func remove(forKey key: String) {
        cache.removeObject(forKey: key as NSString)
    }
    
    func clear() {
        cache.removeAllObjects()
    }
}
