//
//  FetchMovieImagesUseCase.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 19/05/26.
//

import Foundation

final class FetchMovieImagesUseCase {
    
    private let repository: MovieRepositoryProtocol
    
    init(repository: MovieRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute(movieId: Int) async throws -> [MovieImage] {
        let images = try await repository.fetchMovieImages(movieId: movieId)
        return Array(images.prefix(5))
    }
    
}
