//
//  JSONDataExtensions.swift
//  OVMovieSearchTests
//
//  Created by Jp LaFond on 11/5/25.
//

import Foundation
import XCTest

extension XCTestCase {
    enum JSONError: Error {
        case unknownFile(String)
        case emptyFile(String)
    }

    enum KnownJSON: String {
        case breakingBadFull = "BreakingBadFull"
        case breakingBadShort = "BreakingBadShort"
        case casablanca = "CasablancaFull"
        case error = "ErrorResponse"
    }

    func dataFrom(_ knownJSON: KnownJSON) throws -> Data {
        try dataFrom(jsonFile: knownJSON.rawValue)
    }

    func dataFrom(jsonFile: String) throws -> Data {
        let bundle = Bundle(for: type(of: self))

        guard let url = bundle.url(forResource: jsonFile, withExtension: "json") else {
            throw JSONError.unknownFile(jsonFile)
        }

        let data = try Data(contentsOf: url)

        guard !data.isEmpty else {
            throw JSONError.emptyFile(jsonFile)
        }

        return data
    }
}

extension XCTestCase.JSONError: LocalizedError {
    var errorDescription: String? {
        switch self {
        case .unknownFile(let fileName):
            return "JSON file not found: \(fileName)"
        case .emptyFile(let fileName):
            return "Empty JSON file: \(fileName)"
        }
    }
}
