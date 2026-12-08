//
//  ItunesResponseDTO.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 05/12/2026.
//
import Foundation

struct ItunesResponseDTO: Decodable {
    let results: [ItunesTrackDTO]
}

struct ItunesTrackDTO: Decodable {
    let trackId: Int?
    let trackName: String?
    let artistName: String?
    let collectionName: String?
    let artworkUrl100: String?
    let releaseDate: String?
}

extension ItunesTrackDTO {
    func toDomain() -> Track? {
        guard let trackId, let trackName, let artistName else { return nil }
        return Track(
            id: trackId,
            name: trackName,
            artist: artistName,
            album: collectionName,
            artworkURL: artworkUrl100.flatMap{ URL(string: $0) },
            date: releaseDate.flatMap{ try? Date($0, strategy: .iso8601) }
        )
    }
}
