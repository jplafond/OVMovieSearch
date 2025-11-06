//
//  MovieFailureResultTests.swift
//  OVMovieSearchTests
//
//  Created by Jp LaFond on 11/5/25.
//

import XCTest

@testable import OVMovieSearch

final class MovieFailureResultTests: XCTestCase {

    func test_forCasablanca_mapsAsExpected() throws {
        let jsonData = try XCTUnwrap(try dataFrom(.error))

        let failureResult = try XCTUnwrap(JSONDecoder().decode(MovieFailureResult.self, from: jsonData))

        XCTAssertEqual(failureResult.error, "Movie not found!")
        XCTAssertEqual(failureResult.response, "False")
        XCTAssertEqual(failureResult.responseBool, false)
    }

}
