//
//  SearchViewModel.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 05/12/2026.
//
import Foundation

@MainActor
@Observable
final class SearchViewModel {
    
    var query: String = ""
    
    private(set) var results: [Track] = []
    private(set) var isLoading: Bool = false
    private(set) var errorMessage: String?
    
    private let repository: any SearchRepository
    
    init(repository: any SearchRepository) {
        self.repository = repository
    }
    
    func search() {
        let term = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !term.isEmpty else {
            results = []
            errorMessage = nil
            return
        }
        Task {
            isLoading = true
            errorMessage = nil
            do {
                results = try await repository.searchTracks(query: term)
            } catch let error as SearchError {
                results = []
                errorMessage = error.message
            } catch {
                results = []
                errorMessage = "Ha ocurrido un error inesperado"
            }
            isLoading = false
        }
    }
    
}
