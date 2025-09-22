//
//  APIClientTests.swift
//  RickipediaNetworking
//
//  Created by Alexandru Jdanov on 22/9/25.
//

import XCTest
@testable import Networking

// MARK: - Dummy Response
private struct DummyResponse: Codable, Equatable {
    let id: Int
    let name: String
}

final class APIClientTests: XCTestCase {
    
    func test_request_success_decodesSnakeCaseJSON() async throws {
        // given
        guard let url = URL(string: "https://rickandmortyapi.com/api/test") else {
            return XCTFail("Invalid URL")
        }
        guard let json = #"{"id":1,"name":"Rick"}"#.data(using: .utf8) else {
            return XCTFail("Failed to encode JSON string")
        }
        guard let response = HTTPURLResponse(
            url: url,
            statusCode: 200,
            httpVersion: nil,
            headerFields: nil
        ) else {
            return XCTFail("Failed to create HTTPURLResponse")
        }
        
        let session = makeMockedSession { _ in (response, json) }
        let client = APIClient(session: session)

        // when
        let result: DummyResponse = try await client.request(DummyEndpoint())

        // then
        XCTAssertEqual(result, DummyResponse(id: 1, name: "Rick"))
    }
    
    func test_request_throwsOnServerError() async {
        // given
        guard let url = URL(string: "https://rickandmortyapi.com/api/test"),
              let response = HTTPURLResponse(
                url: url,
                statusCode: 500,
                httpVersion: nil,
                headerFields: nil
              ) else {
            return XCTFail("Failed to prepare response")
        }
        
        let session = makeMockedSession { _ in (response, Data()) }
        let client = APIClient(session: session)

        // when / then
        await XCTAssertThrowsErrorAsync(
            try await (client.request(DummyEndpoint()) as DummyResponse)
        ) { error in
            guard let urlError = error as? URLError else {
                return XCTFail("Expected URLError, got \(error)")
            }
            XCTAssertEqual(urlError.code, .badServerResponse)
        }
    }

    func test_request_throwsOnInvalidJSON() async {
        // given
        guard let url = URL(string: "https://rickandmortyapi.com/api/test"),
              let response = HTTPURLResponse(
                url: url,
                statusCode: 200,
                httpVersion: nil,
                headerFields: nil
              ) else {
            return XCTFail("Failed to prepare response")
        }
        
        let invalidData = Data("not json".utf8)
        let session = makeMockedSession { _ in (response, invalidData) }
        let client = APIClient(session: session)

        // when / then
        await XCTAssertThrowsErrorAsync(
            try await (client.request(DummyEndpoint()) as DummyResponse)
        )
    }
}

