//
//  RickAndMortyEndpoint.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

import Foundation
import Networking

enum RickAndMortyEndpoint {
    case characters(page: Int, species: String? = nil)
    case character(id: Int)
}

extension RickAndMortyEndpoint: Endpoint {
    var path: String {
        switch self {
        case .characters:
            return "/character"
        case .character(let id):
            return "/character/\(id)"
        }
    }

    var method: HTTPMethod { .get }

    var queryItems: [URLQueryItem]? {
        switch self {
        case let .characters(page, species):
            var items = [URLQueryItem(name: "page", value: "\(page)")]
            if let species, !species.isEmpty {
                items.append(URLQueryItem(name: "species", value: species))
            }
            return items
        case .character:
            return nil
        }
    }
}
