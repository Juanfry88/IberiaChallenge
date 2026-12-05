//
//  EmptyStateView.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 05/12/2026.
//

import SwiftUI

struct EmptyStateView: View {
    
    var title: String = "¡Descubre!"
    var image: String = "music.quarternote.3"
    var message: String = "Escribe abajo tu canción o artista favorito"
    
    var body: some View {
        ContentUnavailableView(
            title,
            systemImage: image,
            description: Text(message)
        )
    }
}

#Preview {
    EmptyStateView()
}
