//
//  SearchView.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 05/12/2026.
//

import SwiftUI

struct SearchView: View {
    
    @State private var query: String = ""
    
    private let allTracks = [
        Track(id: 1, name: "Reliquia", artist: "Rosalía", album: "Lux"),
        Track(id: 2, name: "Yellow", artist: "Coldplay", album: "Parachutes"),
        Track(id: 3, name: "Viva la Vida", artist: "Coldplay", album: "Viva La Vida"),
    ]
    
    private var results: [Track] {
        guard !query.isEmpty else { return allTracks }
        return allTracks.filter {
            $0.name.localizedCaseInsensitiveContains(query) ||
            $0.artist.localizedCaseInsensitiveContains(query)
        }
    }
    
    
    var body: some View {
        NavigationStack{
            List(results) { track in
                VStack(alignment: .leading){
                    Text(track.name)
                        .font(.headline)
                    Text(track.artist)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Buscar música")
            .searchable(text: $query, prompt: "Canción o artista")
        }
    }
}

#Preview {
    SearchView()
}
