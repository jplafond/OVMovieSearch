//
//  SearchResultView.swift
//  OVMovieSearch
//
//  Created by Jp LaFond on 11/6/25.
//

import SwiftUI

struct SearchResultView: View {
    @State var searchText = ""
    @State var movie: Movie?

    var body: some View {
        ScrollView {
            VStack {
                Text("Welcome to Movie Search")
                    .font(.headline)
                HStack {
                    TextField("Movie Title to Search...",
                              text: $searchText)
                    .onChange(of: searchText) {
                        // Clear out the old movie results
                        movie = nil
                    }
                    .padding()
                    .background(Color.white)
                    .border(Color.gray)
                    Button("Search") {
                        guard !searchText.isEmpty else { return }

                        Task {
                            self.movie = await OMDBCall.search(for: searchText)
                        }
                    }
                }
                .padding()
                if let movie {
                    switch movie {
                    case let .success(movieResult):
                        MovieView(movie: movieResult)
                    case let .failure(failureResult):
                        FailureView(failureResult: failureResult)
                    case .error:
                        FailureView(failureResult: .default)
                    }
                }
                Spacer()
            }
        }
        .padding()
        .background(Color.gray.opacity(0.2))
    }
}

#Preview {
    SearchResultView(movie: .success(.casablanca))
}
