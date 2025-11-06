//
//  MovieResultTests.swift
//  OVMovieSearchTests
//
//  Created by Jp LaFond on 11/5/25.
//

import XCTest

@testable import OVMovieSearch

final class MovieResultTests: XCTestCase {

    func test_forBreakingBadShort_mapsAsExpected() throws {
        let jsonData = try XCTUnwrap(try dataFrom(.breakingBadShort))

        let movieResult = try XCTUnwrap(JSONDecoder().decode(MovieResult.self, from: jsonData))

        XCTAssertEqual(movieResult.title, "Breaking Bad")
        XCTAssertEqual(movieResult.posterUrl,
                       "https://m.media-amazon.com/images/M/MV5BMzU5ZGYzNmQtMTdhYy00OGRiLTg0NmQtYjVjNzliZTg1ZGE4XkEyXkFqcGc@._V1_SX300.jpg")
        XCTAssertEqual(movieResult.plot,
                       "A chemistry teacher diagnosed with inoperable lung cancer turns to manufacturing and selling methamphetamine with a former student to secure his family's future.")
        XCTAssertEqual(movieResult.imdbRating, "9.5")
        XCTAssertEqual(movieResult.starValue?.stars, 5)
    }

    func test_forBreakingBadFull_mapsAsExpected() throws {
        let jsonData = try XCTUnwrap(try dataFrom(.breakingBadFull))

        let movieResult = try XCTUnwrap(JSONDecoder().decode(MovieResult.self, from: jsonData))

        XCTAssertEqual(movieResult.title, "Breaking Bad")
        XCTAssertEqual(movieResult.posterUrl,
                       "https://m.media-amazon.com/images/M/MV5BMzU5ZGYzNmQtMTdhYy00OGRiLTg0NmQtYjVjNzliZTg1ZGE4XkEyXkFqcGc@._V1_SX300.jpg")
        XCTAssertEqual(movieResult.plot,
                       "When chemistry teacher Walter White is diagnosed with Stage III cancer and given only two years to live, he decides he has nothing to lose. He lives with his teenage son, who has cerebral palsy, and his wife, in New Mexico. Determined to ensure that his family will have a secure future, Walt embarks on a career of drugs and crime. He proves to be remarkably proficient in this new world as he begins manufacturing and selling methamphetamine with one of his former students. The series tracks the impacts of a fatal diagnosis on a regular, hard working man, and explores how a fatal diagnosis affects his morality and transforms him into a major player of the drug trade.")
        XCTAssertEqual(movieResult.imdbRating, "9.5")
        XCTAssertEqual(movieResult.starValue?.stars, 5)
    }

    func test_forCasablanca_mapsAsExpected() throws {
        let jsonData = try XCTUnwrap(try dataFrom(.casablanca))

        let movieResult = try XCTUnwrap(JSONDecoder().decode(MovieResult.self, from: jsonData))

        XCTAssertEqual(movieResult.title, "Casablanca")
        XCTAssertEqual(movieResult.posterUrl,
                       "https://m.media-amazon.com/images/M/MV5BNWEzN2U1YTYtYTQyMS00NTVkLWE2NGQtZWFlMmM0MDNjMmRiXkEyXkFqcGc@._V1_SX300.jpg")
        XCTAssertEqual(movieResult.plot,
                       "The story of Rick Blaine, a cynical world-weary ex-patriate who runs a nightclub in Casablanca, Morocco during the early stages of WWII. Despite the pressure he constantly receives from the local authorities, Rick's cafe has become a kind of haven for refugees seeking to obtain illicit letters that will help them escape to America. But when Ilsa, a former lover of Rick's, and her husband, show up to his cafe one day, Rick faces a tough challenge which will bring up unforeseen complications, heartbreak and ultimately an excruciating decision to make.")
        XCTAssertEqual(movieResult.imdbRating, "8.5")
        XCTAssertEqual(movieResult.starValue?.stars, 5)
    }

    func test_error_failsAsExpected() throws {
        let jsonData = try XCTUnwrap(try dataFrom(.error))

        do {
            _ = try JSONDecoder().decode(MovieResult.self, from: jsonData)
            XCTFail("Don't expect to get to this")
        }
        catch DecodingError.keyNotFound(let key, let context) {
            XCTAssertNotNil(key)
            XCTAssertNotNil(context)
        }
        catch {
            XCTFail("Unknown error: \(error)")
        }
    }

}
