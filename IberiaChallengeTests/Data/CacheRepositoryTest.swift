//
//  CacheRepositoryTest.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 09/12/2026.
//
import Testing

@testable import IberiaChallenge

struct CacheRepositoryTest {
    
    @Test func `firstSearchCallRepository`() async throws {
        let tracks = [Track.stub()]
        let repository = SearchRepositoryMock(result: .success(tracks))
        let sut = CacheRepository(repository: repository, cache: SearchCache(timeToLive: 300))
        
        let result = try await sut.searchTracks(query: "coldplay")
        
        #expect(result == tracks)
        #expect(repository.recievedQueries == ["coldplay"])
    }
    
    @Test func `secondSearchCallCache`() async throws {
        let tracks = [Track.stub()]
        let repository = SearchRepositoryMock(result: .success(tracks))
        let sut = CacheRepository(repository: repository, cache: SearchCache(timeToLive: 300))
        
        _ = try await sut.searchTracks(query: "coldplay")
        _ = try await sut.searchTracks(query: "coldplay")

        #expect(repository.recievedQueries.count == 1)
    }
    
    @Test func `queryIsCaseInsensitive`() async throws {
        let tracks = [Track.stub()]
        let repository = SearchRepositoryMock(result: .success(tracks))
        let sut = CacheRepository(repository: repository, cache: SearchCache(timeToLive: 300))
        
        _ = try await sut.searchTracks(query: "Coldplay")
        _ = try await sut.searchTracks(query: " coldplay ")

        #expect(repository.recievedQueries.count == 1)
    }
    
    @Test func `expiredEntryCallRepositoryAgain`() async throws {
        let clock = FakeClock()
        let tracks = [Track.stub()]
        let repository = SearchRepositoryMock(result: .success(tracks))
        let sut = CacheRepository(repository: repository, cache: SearchCache(timeToLive: 300, now: clock.now))
        
        _ = try await sut.searchTracks(query: "coldplay")
        clock.advance(by: 301)
        _ = try await sut.searchTracks(query: "coldplay")
        
        #expect(repository.recievedQueries.count == 2)
    }
    
    @Test func errorNotCached() async throws {
        let error = SearchError.connectivity
        let repository = SearchRepositoryMock(result: .failure(error))
        let sut = CacheRepository(repository: repository, cache: SearchCache(timeToLive: 300))
        
        _ = try? await sut.searchTracks(query: "coldplay") //con el ? no termina el test
        _ = try? await sut.searchTracks(query: "coldplay")
        
        #expect(repository.recievedQueries.count == 2)
    }
}
