//
//  IberiaChallengeApp.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 05/12/2026.
//

import SwiftUI

@main
struct IberiaChallengeApp: App {
    
    @State private var searchViewModel = SearchViewModel(repository: CacheRepository(repository: ItunesRepository(), cache: SearchCache(timeToLive: 5 * 60)))
    
    var body: some Scene {
        WindowGroup {
            SearchView(viewModel: searchViewModel)
        }
    }
}
