//
//  ErrorPresenter.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 23/9/25.
//

import Foundation

protocol ErrorPresenter {
    func message(for error: AppError) -> String
}

struct DefaultErrorPresenter: ErrorPresenter {
    func message(for error: AppError) -> String {
        error.localizedDescription
    }
}
