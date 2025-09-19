//
//  EndpointTests.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 19/9/25.
//

import XCTest
@testable import Rickipedia
@testable import Networking

@MainActor
final class EndpointTests: XCTestCase {

    func test_characters_buildsCorrectURL() {
        // given
        let ep = RickAndMortyEndpoint.characters(page: 2, species: "Human")

        // when
        let request = ep.urlRequest

        // then
        XCTAssertEqual(request?.url?.absoluteString,
                       "https://rickandmortyapi.com/api/character?page=2&species=Human")
        XCTAssertEqual(request?.httpMethod, "GET")
    }

    func test_character_buildsCorrectURL() {
        // given
        let ep = RickAndMortyEndpoint.character(id: 42)

        // when
        let request = ep.urlRequest

        // then
        XCTAssertEqual(request?.url?.absoluteString,
                       "https://rickandmortyapi.com/api/character/42")
        XCTAssertEqual(request?.httpMethod, "GET")
    }
}
