//
//  AppError.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

import Foundation

enum AppError: Error, LocalizedError, Equatable {
    case network
    case decoding
    case notFound
    case unauthorized
    case custom(String)

    var errorDescription: String? {
        switch self {
        case .network: return "network_error".localized
        case .decoding: return "decoding_error".localized
        case .notFound: return "not_found_error".localized
        case .unauthorized: return "unauthorized_error".localized
        case .custom(let message): return message
        }
    }
}
