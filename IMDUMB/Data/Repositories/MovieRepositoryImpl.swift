//
//  MovieRepositoryImpl.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 17/05/26.
//

import Foundation

final class MovieRepositoryImpl:
    MovieRepositoryProtocol {

    private let apiClient: APIClientProtocol

    init(apiClient: APIClientProtocol) {
        self.apiClient = apiClient
    }

    func fetchGenres() async throws -> [Genre] {
        let response: GenreResponseDTO = try await apiClient.request(
            endpoint: .genres
        )
        return response.genres
    }

    func fetchMovies(genreId: Int) async throws -> [Movie] {
        let response: MovieResponseDTO = try await apiClient.request(
            endpoint: .moviesByGenre(genreId)
        )
        return response.results.map {
            $0.toDomain()
        }
    }
    
}
