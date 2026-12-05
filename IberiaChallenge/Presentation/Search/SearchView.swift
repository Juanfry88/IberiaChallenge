//
//  SearchView.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 05/12/2026.
//

import SwiftUI

struct SearchView: View {
    
    @Bindable var viewModel: SearchViewModel
    
    var body: some View {
        NavigationStack{
            List(viewModel.results) { track in
                NavigationLink(value: track) {
                    VStack(alignment: .leading){
                        Text(track.name)
                            .font(.headline)
                        Text(track.artist)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("Buscar música")
            .navigationDestination(for: Track.self) { track in
                TrackDetailView(track: track)
            }
            .searchable(text: $viewModel.query, prompt: "Canción o artista")
            .onChange(of: viewModel.query) {
                viewModel.search()
            }
            .overlay {
                if viewModel.isLoading {
                    LoadingStateView()
                } else if let error = viewModel.errorMessage {
                    ErrorStateView(message: error)
                } else if viewModel.results.isEmpty {
                    EmptyStateView()
                }
            }
        }
    }
}

#Preview {
    SearchView(viewModel: SearchViewModel(repository: ItunesRepository()))
}
