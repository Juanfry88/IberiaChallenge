//
//  Track.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 05/12/2026.
//
import Foundation

struct Track: Identifiable, Hashable {
    let id: Int
    let name: String
    let artist: String
    let album: String?
    let artworkURL: URL?
    let date: Date?
}
