//
//  Logger.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

import Foundation

enum Logger {
    static func debug(_ message: String,
                      file: String = #file,
                      function: String = #function,
                      line: Int = #line) {
        #if DEBUG
        let filename = (file as NSString).lastPathComponent
        print("🐛 [\(filename):\(line)] \(function) -> \(message)")
        #endif
    }
}
