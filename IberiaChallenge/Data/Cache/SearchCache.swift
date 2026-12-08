//
//  SearchCache.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 08/12/2026.
//
import Foundation

actor SearchCache {
    
    private struct Entry {
        let tracks: [Track]
        let expirationDate: Date
    }
    private var entries: [String: Entry] = [:]
    private let timeToLive: TimeInterval
    private let now: @Sendable () -> Date
    
    init(timeToLive: TimeInterval, now: @Sendable @escaping () -> Date = { Date() }) {
        self.timeToLive = timeToLive
        self.now = now
    }
    
    // Get tracks from Cache
    func tracks(for query: String) -> [Track]? {
        guard let entry = entries[query] else { return nil }
        //Check expiration date
        guard now() < entry.expirationDate else {
            entries[query] = nil
            return nil
        }
        return entry.tracks
    }
    
    // Save tracks in cache
    func save(tracks: [Track], query: String) {
        entries[query] = Entry(tracks: tracks, expirationDate: now().addingTimeInterval(timeToLive))
    }
    
}
