//
//  TrackDetailView.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 05/12/2026.
//

import SwiftUI

struct TrackDetailView: View {
    
    let track: Track
    
    var body: some View {
        List {
            //MARK: Image
            Section{
                ArtworkView(url: track.artworkURL)
            }
            //MARK: Info
            Section {
                LabeledContent("Título", value: track.name)
                LabeledContent("Artista", value: track.artist)
                if let album = track.album {
                    LabeledContent("Álbum", value: album)
                }
                if let date = track.date {
                    LabeledContent("Fecha", value: date.formatted(date: .abbreviated, time: .omitted))
                }
            }
        }
        .navigationTitle(track.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    
    NavigationStack{
        TrackDetailView(track: Track(id: 1, name: "Yellow", artist: "Coldplay", album: "Parachutes", artworkURL: nil, date: .now))
    }
}
