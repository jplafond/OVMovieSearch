//
//  StarValue.swift
//  OVMovieSearch
//
//  Created by Jp LaFond on 11/5/25.
//

import Foundation

enum StarValue {
    static let maxStars = 5

    case value(Int)

    var stars: Int {
        switch self {
        case let .value(intValue):
            return intValue
        }
    }

    var selectedStars: String {
        String(repeating: "⭐️", count: stars)
    }

    static func unselectedStars(of starValue: StarValue?) -> String {
        guard let starValue else {
            return String(repeating: "⬜️", count: maxStars)
        }
        guard starValue.stars < maxStars else {
            return ""
        }

        return String(repeating: "⬜️", count: maxStars - starValue.stars)
    }

    static func voiceOver(of starValue: StarValue?) -> String {
        guard let starValue,
              starValue.stars > 0 else { return String(localized: "NoStars") }

        return String(format: String(localized: "XOfYStars"), arguments: [starValue.stars, maxStars])
    }

    init?(_ string: String) {
        guard let floatValue = Float(string) else { return nil }

        self.init(floatValue)
    }

    init?(_ floatValue: Float) {
        guard floatValue >= 0.0,
              floatValue <= 10.0 else { return nil }

        let value = Int(ceil(floatValue/10.0 * 5.0))

        guard value >= 0,
              value <= 5 else { return nil }

        self = .value(value)
    }
}
