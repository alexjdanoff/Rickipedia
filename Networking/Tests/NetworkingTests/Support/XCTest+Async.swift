//
//  XCTest+Async.swift
//  RickipediaNetworking
//
//  Created by Alexandru Jdanov on 22/9/25.
//

import XCTest

extension XCTestCase {
    func XCTAssertThrowsErrorAsync<T>(
        _ expression: @autoclosure @escaping () async throws -> T,
        _ message: @autoclosure () -> String = "",
        file: StaticString = #filePath,
        line: UInt = #line,
        _ errorHandler: (_ error: Error) -> Void = { _ in }
    ) async {
        do {
            _ = try await expression()
            XCTFail("Expected error to be thrown. " + message(), file: file, line: line)
        } catch {
            errorHandler(error)
        }
    }
}
