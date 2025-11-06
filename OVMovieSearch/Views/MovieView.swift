//
//  MovieView.swift
//  OVMovieSearch
//
//  Created by Jp LaFond on 11/6/25.
//

import SwiftUI

struct MovieView: View {
    @State var movie: MovieResult
    let spacing: CGFloat = 8
    let borderColor: Color = .gray.opacity(0.2)

    var body: some View {
        VStack(spacing: spacing) {
            Text(movie.title)
                .font(.title3)
            StarView(value: movie.starValue)
            if let imageURL = movie.posterImageUrl {
                AsyncImage(url: imageURL) { image in
                    image
                        .resizable()
                } placeholder: {
                    Image(systemName: "movieclapper")
                }
                .aspectRatio(contentMode: .fit)
                .padding(spacing/2)
                .border(borderColor)
            } else {
                Image(systemName: "movieclapper")
                    .aspectRatio(contentMode: .fit)
                    .padding(spacing/2)
                    .border(borderColor)
            }
            Text(movie.plot)
                .font(.caption)

        }
        .padding()
    }
}

#Preview {
    MovieView(movie: .casablanca)
}
