//
//  MovieResult.swift
//  OVMovieSearch
//
//  Created by Jp LaFond on 11/5/25.
//

import Foundation

struct MovieResult: Codable, Equatable {
    let title: String
    let plot: String
    let posterUrl: String
    let imdbRating: String

    enum CodingKeys: String, CodingKey {
        case title = "Title"
        case plot = "Plot"
        case posterUrl = "Poster"
        case imdbRating
    }

    /// Dynamic Property converting the imdbRating into our validated ``StarValue`` model.
    var starValue: StarValue? {
        StarValue(imdbRating)
    }

    /// Dynamic Propety converting the posterUrl into a URL for the image
    var posterImageUrl: URL? {
        URL(string: posterUrl)
    }
}

#if DEBUG
// Canned information for verifying the views
extension MovieResult {
    static var casablanca: MovieResult {
        MovieResult(title: "Casablanca",
                    plot: "The story of Rick Blaine, a cynical world-weary ex-patriate who runs a nightclub in Casablanca, Morocco during the early stages of WWII. Despite the pressure he constantly receives from the local authorities, Rick's cafe has become a kind of haven for refugees seeking to obtain illicit letters that will help them escape to America. But when Ilsa, a former lover of Rick's, and her husband, show up to his cafe one day, Rick faces a tough challenge which will bring up unforeseen complications, heartbreak and ultimately an excruciating decision to make.",
                    posterUrl: "https://m.media-amazon.com/images/M/MV5BNWEzN2U1YTYtYTQyMS00NTVkLWE2NGQtZWFlMmM0MDNjMmRiXkEyXkFqcGc@._V1_SX300.jpg",
                    imdbRating: "8.5")
    }
}
#endif
