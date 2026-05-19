//
//  MovieRepositoryImpl.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 17/05/26.
//

import Foundation

final class MovieRepositoryImpl: MovieRepositoryProtocol {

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
    
    func fetchMovieImages(movieId: Int) async throws -> [MovieImage] {
        let response: MovieImagesDTO = try await apiClient.request(
            endpoint: .images(movieId)
        )
        return response.backdrops.compactMap { backdrop in
            guard let url = URL(string: Environment.imageBaseURL + backdrop.filePath) else { return nil }
            return MovieImage(url: url)
        }
    }
    
    func fetchMovieActors(movieId: Int) async throws -> [MovieActor] {
        let dto: MovieActorsDTO = try await apiClient.request(
            endpoint: .actors(movieId)
        )
        return dto.actors.map { actor in
            MovieActor(
                id: actor.id,
                name: actor.name,
                character: actor.character,
                profileURL: actor.profilePath.flatMap {
                    URL(string: Environment.imageBaseURL + $0)
                }
            )
        }
    }
    
}
