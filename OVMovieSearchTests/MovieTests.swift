//
//  MovieTests.swift
//  OVMovieSearchTests
//
//  Created by Jp LaFond on 11/5/25.
//

import XCTest

@testable import OVMovieSearch

final class MovieTests: XCTestCase {

    func test_validCase_returnsSuccess() throws {
        let jsonData = try XCTUnwrap(try dataFrom(.casablanca))

        let sut = Movie(jsonData)

        let movieResult = try XCTUnwrap(sut.movieResult)

        XCTAssertEqual(sut, Movie.success(movieResult))
    }

    func test_expectedErrorCase_returnsFailure() throws {
        let jsonData = try XCTUnwrap(try dataFrom(.error))

        let sut = Movie(jsonData)

        XCTAssertNil(sut.movieResult)

        XCTAssertEqual(sut, Movie.failure(MovieFailureResult(error: "Movie not found!", response: "False")))
    }

    func test_invalidErrorCase_resultsError() throws {
        let data = try XCTUnwrap("This is not valid JSON.".data(using: .utf8))

        let sut = Movie(data)

        XCTAssertNil(sut.movieResult)
        XCTAssertEqual(sut, Movie.error)
        // This defaults to "Movie not found!" when presented in the SearchResultView
    }
}
