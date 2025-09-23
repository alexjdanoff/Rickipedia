//
//  CharactersPage.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 23/9/25.
//

import Foundation

struct CharactersPage {
    let info: PageInfo
    let results: [Character]
}

struct PageInfo {
    let count: Int
    let pages: Int
    let next: String?
    let prev: String?
}
