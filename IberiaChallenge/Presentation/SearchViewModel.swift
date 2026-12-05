//
//  SearchViewModel.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 05/12/2026.
//
import Foundation

@MainActor
@Observable
final class SearchViewModel {
    
    var query: String = ""
    private(set) var results: [Track] = []
    private let allTracks = [
        Track(id: 1, name: "Reliquia", artist: "Rosalía", album: "Lux"),
        Track(id: 2, name: "Yellow", artist: "Coldplay", album: "Parachutes"),
        Track(id: 3, name: "Viva la Vida", artist: "Coldplay", album: "Viva La Vida"),
    ]
    
    init() {
        results = allTracks
    }
    
    func search() {
        guard !query.isEmpty else {
            results = allTracks
            return
        }
        results = allTracks.filter {
            $0.name.localizedCaseInsensitiveContains(query) ||
            $0.artist.localizedCaseInsensitiveContains(query)
        }
    }
    
}
