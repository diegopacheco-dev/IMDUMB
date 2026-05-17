//
//  FetchGenresUseCase.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 17/05/26.
//

import Foundation

final class FetchGenresUseCase {

    private let repository: MovieRepositoryProtocol

    init(repository: MovieRepositoryProtocol) {
        self.repository = repository
    }

    func execute() async throws -> [Genre] {
        try await repository.fetchGenres()
    }
    
}
