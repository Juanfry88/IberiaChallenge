//
//  SearchViewModelTest.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 09/12/2026.
//
import Testing

@testable import IberiaChallenge

@MainActor
struct SearchViewModelTest {
    
    @Test func `showResultWhenSearchSucced`() async throws {
        let tracks = [Track.stub()]
        let useCase = SearchTracksUseCaseMock { _ in tracks }
        let sut = SearchViewModel(searchTracks: useCase, debounce: .zero)
        
        sut.query = "coldplay"
        sut.search()
        await sut.searchTask?.value
        
        #expect(sut.results == tracks)
        #expect(sut.errorMessage == nil)
        #expect(sut.isLoading == false)
    }
    
    @Test func isLoadingWhileSearch() async throws {
        let tracks = [Track.stub()]
        let useCase = SearchTracksUseCaseMock { _ in tracks }
        let sut = SearchViewModel(searchTracks: useCase, debounce: .zero)
        
        sut.query = "coldplay"
        sut.search()

        #expect(sut.isLoading == true)
    }
    
    @Test func `showErrorWhenSearchFails`() async throws {
        let error = SearchError.connectivity
        let useCase = SearchTracksUseCaseMock { _ in throw error }
        let sut = SearchViewModel(searchTracks: useCase, debounce: .zero)
        
        sut.query = "coldplay"
        sut.search()
        await sut.searchTask?.value

        #expect(sut.errorMessage == error.message)
        #expect(sut.results.isEmpty)
        #expect(sut.isLoading == false)
    }
    
    @Test func emptyQueryClearResultWithoutSearching() async throws {
        let tracks = [Track.stub()]
        let useCase = SearchTracksUseCaseMock { _ in tracks }
        let sut = SearchViewModel(searchTracks: useCase, debounce: .zero)
        
        sut.query = "coldplay"
        sut.search()
        await sut.searchTask?.value
        sut.query = " "
        sut.search()
        
        #expect(sut.results.isEmpty)
        #expect(useCase.receivedQueries == ["coldplay"])
        #expect(sut.isLoading == false)
    }
    
    @Test func fastTyping() async throws {
        let tracks = [Track.stub()]
        let useCase = SearchTracksUseCaseMock { _ in tracks }
        let sut = SearchViewModel(searchTracks: useCase, debounce: .milliseconds(100))
        
        for text in ["c", "co", "col"] {
            sut.query = text
            sut.search()
        }
        await sut.searchTask?.value
        
        #expect(useCase.receivedQueries == ["col"])
    }
}
