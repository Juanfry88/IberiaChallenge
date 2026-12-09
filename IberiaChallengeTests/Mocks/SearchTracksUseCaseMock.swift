//
//  SearchTracksUseCaseMock.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 09/12/2026.
//
import Foundation

@testable import IberiaChallenge

final class SearchTracksUseCaseMock: SearchTracksUseCase {
    
    private let handler: (String) async throws -> [Track]
    private(set) var receivedQueries: [String] = []
    
    init(handler: @escaping (String) async throws -> [Track]) {
        self.handler = handler
    }
    
    func execute(query: String) async throws -> [Track] {
        receivedQueries.append(query)
        return try await handler(query)
    }
    
}
