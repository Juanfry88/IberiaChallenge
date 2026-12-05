//
//  SearchRepository.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 05/12/2026.
//

protocol SearchRepository {
    func searchTracks(query: String) async throws -> [Track]
}
