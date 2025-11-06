//
//  StarValueTests.swift
//  OVMovieSearchTests
//
//  Created by Jp LaFond on 11/5/25.
//

import Testing

@testable import OVMovieSearch

struct StarValueTests {

    // MARK: - Initializer Tests

    // MARK: Negative Cases
    @Test func initWithNonNumericStringIsNil() async throws {
        let sut = StarValue("NotANumber")
        #expect(sut == nil)
    }

    @Test func initWithNegativeIntStringisNil() async throws {
        let sut = StarValue("-10")
        #expect(sut == nil)
    }

    @Test func initWithOutOfBoundsIntStringisNil() async throws {
        let sut = StarValue("11")
        #expect(sut == nil)
    }

    // MARK: Positive Cases
    @Test func initWithRoundDownValueIsAsExpected() async throws {
        let sut = StarValue("7.1")
        #expect(sut?.stars == 4)
    }

    @Test func initWithRoundUpValueIsAsExpected() async throws {
        let sut = StarValue(7.8)
        #expect(sut?.stars == 4)
    }

    // MARK: - Voiceover Tests
    // MARK: Nil/Empty Stars
    @Test func voiceOverWithNilIsAsExpected() async throws {
        let input: StarValue? = nil
        #expect(StarValue.voiceOver(of: input) == String(localized: "NoStars"))
        #expect(StarValue.voiceOver(of: input) == "No stars")
    }

    @Test func voiceOverWithZeroStarsIsAsExpected() async throws {
        let input = StarValue(0)
        #expect(StarValue.voiceOver(of: input) == String(localized: "NoStars"))
        #expect(StarValue.voiceOver(of: input) == "No stars")
    }

    // MARK: 1-5 stars
    @Test func voiceOverWithThreeStarsIsAsExpected() async throws {
        let input = StarValue(6)
        #expect(input?.stars == 3)
        #expect(StarValue.voiceOver(of: input) == String(format: String(localized: "XOfYStars"), arguments: [input?.stars ?? 3, StarValue.maxStars]))
        #expect(StarValue.voiceOver(of: input) == String(format: String(localized: "XOfYStars"), arguments: [3, 5]))
        #expect(StarValue.voiceOver(of: input) == "3 out of 5 stars")
    }
}
