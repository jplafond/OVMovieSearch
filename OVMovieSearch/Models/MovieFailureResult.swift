//
//  MovieFailureResult.swift
//  OVMovieSearch
//
//  Created by Jp LaFond on 11/5/25.
//

import Foundation

struct MovieFailureResult: Codable, Equatable {
    let error: String
    let response: String

    var responseBool: Bool {
        Bool(response.lowercased()) ?? false
    }

    enum CodingKeys: String, CodingKey {
        case error = "Error"
        case response = "Response"
    }
}

// Canned information for verifying the views and for network errors.
extension MovieFailureResult {
    static var `default`: MovieFailureResult {
        .init(error: "Movie not found!",
              response: "False")
    }
}

