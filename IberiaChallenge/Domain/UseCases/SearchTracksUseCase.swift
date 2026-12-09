//
//  SearchTracksUseCase.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 09/12/2026.
//
import Foundation

protocol SearchTracksUseCase {
    func execute(query: String) async throws -> [Track]
}

struct DefaultSearchTracksUseCase: SearchTracksUseCase {
    
    private let repository: any SearchRepository
    
    init(repository: any SearchRepository) {
        self.repository = repository
    }
    
    func execute(query: String) async throws -> [Track] {
        let term = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !term.isEmpty else { return [] }
        return try await repository.searchTracks(query: term)
    }
    
}
