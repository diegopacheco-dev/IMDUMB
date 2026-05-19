//
//  MovieDetailRouter.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 18/05/26.
//

import Foundation
import UIKit

protocol MovieDetailRouterProtocol {

    static func createModule(movie: Movie) -> MovieDetailViewController
}

@MainActor
final class MovieDetailRouter: MovieDetailRouterProtocol {

    static func createModule(movie: Movie) -> MovieDetailViewController {
        let apiClient = APIClient()
        let fetchMovieImagesUseCase = FetchMovieImagesUseCase(repository: MovieRepositoryImpl(apiClient: apiClient))
        let fetchMovieActorsUseCase = FetchMovieActorsUseCase(repository: MovieRepositoryImpl(apiClient: apiClient))
        let presenter = DetailPresenter(
            movie: movie,
            fetchMovieImagesUseCase: fetchMovieImagesUseCase,
            fetchMovieActorsUseCase: fetchMovieActorsUseCase
        )
        let viewController = MovieDetailViewController(presenter: presenter)
        presenter.view = viewController
        return viewController
    }
    
}
