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

final class MovieDetailRouter: MovieDetailRouterProtocol {

    static func createModule(movie: Movie) -> MovieDetailViewController {
        let apiClient = APIClient()
        let fetchMovieImagesUseCase = FetchMovieImagesUseCase(repository: MovieRepositoryImpl(apiClient: apiClient))
        let presenter = DetailPresenter(movie: movie, fetchMovieImagesUseCase: fetchMovieImagesUseCase)
        let viewController = MovieDetailViewController(presenter: presenter)
        presenter.view = viewController
        return viewController
    }
    
}
