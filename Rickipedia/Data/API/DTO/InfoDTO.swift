//
//  InfoDTO.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

struct InfoDTO: Decodable {
    let count: Int
    let pages: Int
    let next: String?
    let prev: String?
}
