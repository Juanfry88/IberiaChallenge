//
//  SearchCacheTest.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 09/12/2026.
//
import Foundation
import Testing

@testable import IberiaChallenge

struct SearchCacheTest {
    
    @Test func `returnNilWhenQueryIsNotached`() async throws {
        let sut = SearchCache(timeToLive: 300)
        
        let result = await sut.tracks(for: "coldplay")
        
        #expect(result == nil)
    }
    
    @Test func `returnTracksBeforeExpiration`() async throws {
        let clock = FakeClock()
        let sut = SearchCache(timeToLive: 300, now: clock.now)
        let tracks = [Track.stub()]
        
        await sut.save(tracks: tracks, query: "coldplay")
        clock.advance(by: 299)
        let result = await sut.tracks(for: "coldplay")
        
        #expect(result == tracks)
    }
    
    @Test func `returnNilAfterExpiration`() async throws {
        let clock = FakeClock()
        let sut = SearchCache(timeToLive: 300, now: clock.now)
        let tracks = [Track.stub()]
        
        await sut.save(tracks: tracks, query: "coldplay")
        clock.advance(by: 300)
        let result = await sut.tracks(for: "coldplay")
        
        #expect(result == nil)
    }
    
    @Test func `savingSameQueryReplaceTracks`() async throws {
        let sut = SearchCache(timeToLive: 300)
        let oldTracks = [Track.stub(id: 1)]
        let newTracks = [Track.stub(id: 2)]
        
        await sut.save(tracks: oldTracks, query: "coldplay")
        await sut.save(tracks: newTracks, query: "coldplay")
        
        let result = await sut.tracks(for: "coldplay")
        
        #expect(result == newTracks)
    }
}
