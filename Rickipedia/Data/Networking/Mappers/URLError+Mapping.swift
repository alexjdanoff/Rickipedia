//
//  URLError+Mapping.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 23/9/25.
//

import Foundation

extension AppError {
    static func from(_ error: URLError) -> AppError {
        switch error.code {
        case .notConnectedToInternet,
             .timedOut,
             .networkConnectionLost,
             .cannotFindHost,
             .cannotConnectToHost,
             .dnsLookupFailed:
            return .network

        case .userAuthenticationRequired,
             .userCancelledAuthentication:
            return .unauthorized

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
