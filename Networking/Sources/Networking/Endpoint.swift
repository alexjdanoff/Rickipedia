//
//  Endpoint.swift
//  RickipediaNetworking
//
//  Created by Alexandru Jdanov on 18/9/25.
//

import Foundation

public protocol Endpoint {
    var path: String { get }
    var method: HTTPMethod { get }
    var queryItems: [URLQueryItem]? { get }
    var headers: [String: String] { get }
    var body: Data? { get }
}

public extension Endpoint {
    var scheme: String { "https" }
    var host: String { "rickandmortyapi.com" }
    var basePath: String { "/api" }
    var headers: [String: String] { [:] }
    var body: Data? { nil }
    var queryItems: [URLQueryItem]? { nil }

    var urlRequest: URLRequest? {
        var components = URLComponents()
        components.scheme = scheme
        components.host = host
        components.path = basePath + path
        components.queryItems = queryItems

        guard let url = components.url else { return nil }
        var request = URLRequest(url: url)
        request.httpMethod = method.rawValue
        headers.forEach { request.setValue($1, forHTTPHeaderField: $0) }
        request.httpBody = body
        return request
    }
}

public enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = "DELETE"
}
