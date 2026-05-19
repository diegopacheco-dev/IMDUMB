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
    func reloadImages()
    func reloadActors()
    
}

final class DetailPresenter: MovieDetailPresenterProtocol {
    
    weak var view: MovieDetailViewProtocol?
    private(set) var images: [MovieImage] = []
    private(set) var actors: [MovieActor] = []
    
    private let movie: Movie
    private let fetchMovieImagesUseCase: FetchMovieImagesUseCase
    private let fetchMovieActorsUseCase: FetchMovieActorsUseCase
    
    init(
        movie: Movie,
        fetchMovieImagesUseCase: FetchMovieImagesUseCase,
        fetchMovieActorsUseCase: FetchMovieActorsUseCase
    ) {
        self.movie = movie
        self.fetchMovieImagesUseCase = fetchMovieImagesUseCase
        self.fetchMovieActorsUseCase = fetchMovieActorsUseCase
    }
    
    func viewDidLoad() {
        view?.displayMovie(
            movie,
            shouldShowRatings: FirebaseRemoteConfigManager.shared.showMovieRatings
        )
        loadData()
    }
    
    private func loadData() {
        Task {
            do {
                async let images = fetchMovieImagesUseCase.execute(movieId: movie.id)
                async let actors = fetchMovieActorsUseCase.execute(movieId: movie.id)
                let (movieImages, movieActors) = try await (images, actors)
                self.images = movieImages
                self.actors = movieActors
                view?.reloadImages()
                view?.reloadActors()
            } catch {
                print("error ", error)
            }
        }
    }
    
}
