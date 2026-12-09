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
    
    @Test func lateResultFromCancelledSearchIsIgnored() async throws {
        let oldTracks = [Track.stub(id: 1)]
        let newTracks = [Track.stub(id: 2)]
        var releaseOldSearch: CheckedContinuation<Void, Never>?
        let useCase = SearchTracksUseCaseMock { query in
            if query == "old" {
                await withCheckedContinuation { releaseOldSearch = $0 }
                return oldTracks
            }
            return newTracks
        }
        let sut = SearchViewModel(searchTracks: useCase, debounce: .zero)
        
        sut.query = "old"
        sut.search()
        let oldSearch = sut.searchTask
        while releaseOldSearch == nil { await Task.yield() }
        
        sut.query = "new"
        sut.search()
        await sut.searchTask?.value
        
        releaseOldSearch?.resume()
        await oldSearch?.value
        
        #expect(sut.results == newTracks)
    }
}
