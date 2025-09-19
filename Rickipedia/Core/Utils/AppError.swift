//
//  AppError.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

import Foundation

enum AppError: Error, LocalizedError {
    case network
    case decoding
    case notFound
    case custom(String)

    var errorDescription: String? {
        switch self {
        case .network:
            return "network_error".localized
        case .decoding:
            return "decoding_error".localized
        case .notFound:
            return "not_found_error".localized
        case .custom(let message):
            return message
        }
    }
}

extension AppError {
    static func from(_ error: URLError) -> AppError {
        switch error.code {
        case .notConnectedToInternet,
             .timedOut,
             .cannotFindHost,
             .cannotConnectToHost,
             .networkConnectionLost,
             .dnsLookupFailed:
            return .network
            
        case .userCancelledAuthentication,
             .userAuthenticationRequired:
            return .custom("auth_error".localized)
            
        case .badServerResponse,
             .cannotDecodeContentData,
             .cannotParseResponse:
            return .decoding
            
        case .fileDoesNotExist,
             .resourceUnavailable:
            return .notFound
            
        default:
            return .custom(error.localizedDescription)
        }
    }
}
