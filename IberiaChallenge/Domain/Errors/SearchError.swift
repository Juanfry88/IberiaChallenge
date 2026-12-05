//
//  SearchError.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 05/12/2026.
//

enum SearchError: Error {
    case connectivity
    case server
    case invalidResponse
}

extension SearchError {
    var message: String {
        switch self {
        case .connectivity:
            "Sin conexión. Comprueba tu red"
        case .server:
            "El servicio no está disponible en este momento"
        case .invalidResponse:
            "No se han podido leer los resultados"
        }
    }
}
