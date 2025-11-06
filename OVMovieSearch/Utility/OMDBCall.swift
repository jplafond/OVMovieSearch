//
//  OMDBCall.swift
//  OVMovieSearch
//
//  Created by Jp LaFond on 11/6/25.
//

import Foundation

struct OMDBCall {
    enum OMDBError: Error {
        case invalidURL
    }

    private static let baseURL = "https://www.omdbapi.com/?apikey=\(apiKey)&t="
    private static let apiKey = "ee60b1cc"

    static func search(for title: String) async -> Movie {
        do {
            let url = try self.url(from: title)
            let (data, response) = try await URLSession.shared.data(from: url)

            guard let httpResponse = response as? HTTPURLResponse,
                  httpResponse.statusCode == 200 else {
                return Movie.error
            }

            return Movie(data)
        } catch {
            return Movie.error
        }
    }

    static func url(from title: String) throws -> URL {
        let string = baseURL + normalizeAndEncodeTitle(title)
        guard let url = URL(string: string) else {
            throw OMDBError.invalidURL
        }
        return url
    }

    static func normalizeAndEncodeTitle(_ title: String) -> String {
        title.filter {
            !CharacterSet.punctuationCharacters.contains($0.unicodeScalars.first!)
        }
        .replacingOccurrences(of: " ", with: "+")
    }
}
