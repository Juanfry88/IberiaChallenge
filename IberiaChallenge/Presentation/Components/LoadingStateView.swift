//
//  LoadingStateView.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 05/12/2026.
//

import SwiftUI

struct LoadingStateView: View {
    
    var title: String = "Buscando..."
    
    var body: some View {
        VStack {
            ProgressView()
                .controlSize(.large)
            Text(title)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    LoadingStateView()
}
