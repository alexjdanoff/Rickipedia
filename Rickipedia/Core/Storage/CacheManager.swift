//
//  CacheManager.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

import Foundation

protocol CacheManagerProtocol {
    func get(forKey key: String) -> Data?
    func set(_ data: Data, forKey key: String)
    func remove(forKey key: String)
    func clear()
}

final class CacheManager: CacheManagerProtocol {
    private let cache = NSCache<NSString, NSData>()
    private let limitMB: Int
    
    init(limitMB: Int = 50) {
        self.limitMB = limitMB
        cache.totalCostLimit = limitMB * 1024 * 1024
    }
    
    func get(forKey key: String) -> Data? {
        cache.object(forKey: key as NSString) as Data?
    }
    
    func set(_ data: Data, forKey key: String) {
        cache.setObject(data as NSData, forKey: key as NSString, cost: data.count)
    }
    
    func remove(forKey key: String) {
        cache.removeObject(forKey: key as NSString)
    }
    
    func clear() {
        cache.removeAllObjects()
    }
}
