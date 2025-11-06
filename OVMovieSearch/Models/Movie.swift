//
//  Movie.swift
//  OVMovieSearch
//
//  Created by Jp LaFond on 11/5/25.
//

import Foundation

enum Movie: Equatable {
    case success(MovieResult)
    case failure(MovieFailureResult)
    case error

    var movieResult: MovieResult? {
        if case .success(let result) = self {
            return result
        }
        return nil
    }

    init(_ data: Data) {
        let decoder = JSONDecoder()
        do {
            let movieResult = try decoder.decode(MovieResult.self, from: data)
            self = .success(movieResult)
        } catch {
            do {
                let failureResult = try decoder.decode(MovieFailureResult.self, from: data)
                self = .failure(failureResult)
            } catch {
                self = .error
            }
        }
    }
}
