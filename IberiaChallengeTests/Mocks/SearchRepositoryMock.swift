//
//  SearchRepositoryMock.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 09/12/2026.
//

@testable import IberiaChallenge

final class SearchRepositoryMock: SearchRepository {
    
    private let result: Result<[Track], Error>
    private(set) var recievedQueries: [String] = []
    
    init(result: Result<[Track], Error>) {
        self.result = result
    }
    
    func searchTracks(query: String) async throws -> [Track] {
        recievedQueries.append(query)
        return try result.get()
    }
    
}
