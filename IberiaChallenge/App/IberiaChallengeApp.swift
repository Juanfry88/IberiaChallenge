//
//  IberiaChallengeApp.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 05/12/2026.
//

import SwiftUI

@main
struct IberiaChallengeApp: App {
    
    @State private var searchViewModel = SearchViewModel(repository: ItunesRepository())
    
    var body: some Scene {
        WindowGroup {
            SearchView(viewModel: searchViewModel)
        }
    }
}
