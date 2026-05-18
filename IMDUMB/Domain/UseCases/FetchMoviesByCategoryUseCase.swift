//
//  FetchMoviesByCategoryUseCase.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 17/05/26.
//

import Foundation

final class FetchMoviesByCategoryUseCase {

    private let repository: MovieRepositoryProtocol

    init(repository: MovieRepositoryProtocol) {
        self.repository = repository
    }

    func execute(genreId: Int) async throws -> [Movie] {
        try await repository.fetchMovies(genreId: genreId)        
    }
    
}
