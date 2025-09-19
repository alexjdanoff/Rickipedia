//
//  APIClient.swift
//  RickipediaNetworking
//
//  Created by Alexandru Jdanov on 18/9/25.
//

import Foundation

public protocol APIClientProtocol {
    func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T
}

public final class APIClient: APIClientProtocol {
    private let session: URLSession
    private let decoder: JSONDecoder
    
    public init(session: URLSession = .shared, decoder: JSONDecoder = JSONDecoder()) {
        self.session = session
        self.decoder = decoder
        self.decoder.keyDecodingStrategy = .convertFromSnakeCase
    }
    
    public func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T {
        guard let request = endpoint.urlRequest else {
            throw URLError(.badURL)
        }
        
        let (data, response) = try await session.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        
        guard (200..<300).contains(httpResponse.statusCode) else {
            if httpResponse.statusCode == 404 {
                if let type = T.self as? EmptyResponseRepresentable.Type,
                   let empty = type.emptyValue as? T {
                    return empty
                }
                throw URLError(.fileDoesNotExist)
            } else {
                throw URLError(.badServerResponse)
            }
        }
        
        return try decoder.decode(T.self, from: data)
    }
}

public protocol EmptyResponseRepresentable: Decodable {
    static var emptyValue: Self { get }
}
