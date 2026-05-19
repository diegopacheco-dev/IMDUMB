//
//  FetchMovieActorsUseCase.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 19/05/26.
//

import Foundation

final class FetchMovieCreditsUseCase {
    
    private let repository: MovieRepositoryProtocol
    
    init(repository: MovieRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute(movieId: Int) async throws -> [MovieActor] {
        let actors = try await repository.fetchMovieActors(movieId: movieId)
        return Array(actors.prefix(10))
    }
    
}
