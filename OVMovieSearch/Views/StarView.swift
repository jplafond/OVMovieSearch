//
//  StarView.swift
//  OVMovieSearch
//
//  Created by Jp LaFond on 11/5/25.
//

import SwiftUI

struct StarView: View {
    @State var value: StarValue?

    var body: some View {
        HStack {
            if let value {
                Text(value.selectedStars)
            }
        }
        .accessibilityLabel(StarValue.voiceOver(of: value))
    }
}

#Preview {
    StarView(value: StarValue.value(1))
    StarView(value: StarValue.value(2))
    StarView(value: StarValue.value(3))
    StarView(value: StarValue.value(4))
    StarView(value: StarValue.value(5))
    StarView()
}
