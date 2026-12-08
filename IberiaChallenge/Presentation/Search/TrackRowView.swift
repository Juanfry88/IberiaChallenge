//
//  TrackRowView.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 05/12/2026.
//

import SwiftUI

struct TrackRowView: View {
    
    let track: Track
    
    var body: some View {
        HStack {
            ArtworkView(url: track.artworkURL)
                .frame(width: 80, height: 80)
            VStack(alignment: .leading){
                Text(track.name)
                    .font(.headline)
                Text(track.artist)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

#Preview {
    List {
        TrackRowView(track: Track(id: 1, name: "Yellow", artist: "Coldplay", album: "Parachutes", artworkURL: nil, date: .now))
    }
}
