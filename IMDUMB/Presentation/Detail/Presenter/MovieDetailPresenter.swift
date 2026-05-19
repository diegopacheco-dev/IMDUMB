//
//  MovieDetailPresenter.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 18/05/26.
//

import Foundation

protocol MovieDetailViewProtocol: AnyObject {

    func displayMovie(
        _ movie: Movie,
        shouldShowRatings: Bool
    )
    func reloadData()

}

final class DetailPresenter: MovieDetailPresenterProtocol {
    
    weak var view: MovieDetailViewProtocol?
    private(set) var images: [MovieImage] = []

    private let movie: Movie
    private let fetchMovieImagesUseCase: FetchMovieImagesUseCase

    init(movie: Movie, fetchMovieImagesUseCase: FetchMovieImagesUseCase) {
        self.movie = movie
        self.fetchMovieImagesUseCase = fetchMovieImagesUseCase
    }

    func viewDidLoad() {
        view?.displayMovie(
            movie,
            shouldShowRatings: FirebaseRemoteConfigManager.shared.showMovieRatings
        )
        loadImages()
    }
    
    private func loadImages() {
        Task {
            do {
                images = try await fetchMovieImagesUseCase.execute(movieId: movie.id)
                view?.reloadData()
            } catch {
                // view?.showError(message: "Error al cargar las imágenes")
            }
        }
    }

}
