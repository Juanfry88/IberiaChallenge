//
//  Track+stub.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 09/12/2026.
//
import Foundation

@testable import IberiaChallenge
extension Track {
    static func stub(id: Int = 1, name: String =  "Yellow", artist: String = "Coldplay") -> Track {
        return Track(id: id, name: name, artist: artist, album: nil, artworkURL: nil, date: nil)
    }
}
