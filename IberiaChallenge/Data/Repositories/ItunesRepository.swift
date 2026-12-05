//
//  ItunesRepository.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 05/12/2026.
//
import Foundation

struct ItunesRepository: SearchRepository {
    
    private let session: URLSession
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    func searchTracks(query: String) async throws -> [Track] {
        //Ejemplo de petición: https://itunes.apple.com/search?term=rosalia&media=music&entity=song&limit=1&country=ES
        var components = URLComponents(url: ItunesAPI.baseURL.appending(path: ItunesAPI.searchPath), resolvingAgainstBaseURL: false)!
        components.queryItems = [
            URLQueryItem(name: "term", value: query),
            URLQueryItem(name: "media", value: "music"),
            URLQueryItem(name: "entity", value: "song"),
            URLQueryItem(name: "limit", value: "50"),
            URLQueryItem(name: "country", value: "ES"),
        ]
        
        guard let url = components.url else { throw SearchError.invalidResponse }
                
        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await session.data(from: url)
        } catch {
            if Task.isCancelled { throw CancellationError() }
            throw SearchError.connectivity
        }
        
        guard let httpResponse = response as? HTTPURLResponse else { throw SearchError.invalidResponse }
        guard (200..<300).contains(httpResponse.statusCode) else { throw SearchError.server }
        
        do {
            let responseDTO = try JSONDecoder().decode(ItunesResponseDTO.self, from: data)
            return responseDTO.results.compactMap { $0.toDomain() }
        } catch {
            throw SearchError.invalidResponse
        }
    }
}
