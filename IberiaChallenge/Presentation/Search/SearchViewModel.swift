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
    private let debounce: Duration
    @ObservationIgnored private var searchTask: Task<Void, Never>?
    
    init(repository: any SearchRepository, debounce: Duration = .milliseconds(300)) {
        self.repository = repository
        self.debounce = debounce
    }
    
    func search() {
        searchTask?.cancel()
        
        let term = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !term.isEmpty else {
            results = []
            errorMessage = nil
            isLoading = false
            return
        }
        
        results = []
        errorMessage = nil
        isLoading = true
        
        searchTask = Task {
            do {
                try await Task.sleep(for: debounce)
                let tracks = try await repository.searchTracks(query: term)
                guard !Task.isCancelled else { return }
                results = tracks
            } catch {
                guard !Task.isCancelled else { return }
                errorMessage = (error as? SearchError)?.message ?? "Ha ocurrido un error inesperado"
            }
            isLoading = false
        }
    }
    
}
