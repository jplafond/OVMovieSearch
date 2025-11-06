//
//  FailureView.swift
//  OVMovieSearch
//
//  Created by Jp LaFond on 11/6/25.
//

import SwiftUI

struct FailureView: View {
    @State var failureResult: MovieFailureResult

    var body: some View {
        Text(failureResult.error)
            .foregroundStyle(.red)
            .font(.title)
            .padding()
    }
}

#Preview {
    FailureView(failureResult: .default)
}
