//
//  SearchTracksUseCaseTests.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 09/12/2026.
//
import Testing

@testable import IberiaChallenge

struct SearchTracksUseCaseTests {
    
    @Test func `returnTracksFromRepository`() async throws {
        let tracks = [Track.stub(id: 1), Track.stub(id: 2)]
        let repository = SearchRepositoryMock(result: .success(tracks))
        let sut = DefaultSearchTracksUseCase(repository: repository)
        
        let result = try await sut.execute(query: "coldplay")
        
        #expect(result == tracks)
    }
    
    @Test func `trimsQueryBeforeCallingRepo`() async throws {
        let repository = SearchRepositoryMock(result: .success([]))
        let sut = DefaultSearchTracksUseCase(repository: repository)
        
        _ = try await sut.execute(query: " coldplay ")
        
        #expect(repository.recievedQueries == ["coldplay"])
    }
    
    @Test(arguments: ["", " "]) func `emptyQueryDontCallRepo`(query: String) async throws {
        let repository = SearchRepositoryMock(result: .success([Track.stub()]))
        let sut = DefaultSearchTracksUseCase(repository: repository)
        
        let result = try await sut.execute(query: query)
        
        #expect(result.isEmpty)
        #expect(repository.recievedQueries.isEmpty)
        
    }
    
    @Test func `propagateRepoError`() async throws {
        let error = SearchError.connectivity
        let repository = SearchRepositoryMock(result: .failure(error))
        let sut = DefaultSearchTracksUseCase(repository: repository)
        
        await #expect(throws: error) {
            try await sut.execute(query: "coldplay")
        }
    }
}

