//
//  IberiaChallengeApp.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 05/12/2026.
//

import SwiftUI

@main
struct IberiaChallengeApp: App {
        
    @State private var searchViewModel: SearchViewModel
    
    init() {
        let repository = CacheRepository(repository: ItunesRepository(), cache: SearchCache(timeToLive: 60*5))
        let searchTracks = DefaultSearchTracksUseCase(repository: repository)

        _searchViewModel = State(initialValue: SearchViewModel(searchTracks: searchTracks))
    }
    
    
    var body: some Scene {
        WindowGroup {
            SearchView(viewModel: searchViewModel)
        }
    }
}
