//
//  ItunesResponseDTO.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 05/12/2026.
//

struct ItunesResponseDTO: Decodable {
    let results: [ItunesTrackDTO]
}

struct ItunesTrackDTO: Decodable {
    let trackId: Int?
    let trackName: String?
    let artistName: String?
    let collectionName: String?
}

extension ItunesTrackDTO {
    func toDomain() -> Track? {
        guard let trackId, let trackName, let artistName else { return nil }
        return Track(id: trackId, name: trackName, artist: artistName, album: collectionName)
    }
}
