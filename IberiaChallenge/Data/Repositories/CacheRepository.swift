//
//  CacheRepository.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 08/12/2026.
//
import Foundation

struct CacheRepository: SearchRepository {
    
    private let repository: any SearchRepository
    private let cache: SearchCache
    
    init(repository: any SearchRepository, cache: SearchCache) {
        self.repository = repository
        self.cache = cache
    }
    
    func searchTracks(query: String) async throws -> [Track] {
        let key = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        
        //First search in cached
        if let cachedTracks = await cache.tracks(for: key) {
            return cachedTracks
        }
        
        //If not search on Itunes and SAVE IT
        let tracks = try await repository.searchTracks(query: query)
        await cache.save(tracks: tracks, query: key)
        return tracks
    }
    
}
