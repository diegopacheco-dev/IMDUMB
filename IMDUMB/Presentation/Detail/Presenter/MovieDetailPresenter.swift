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

}

final class DetailPresenter: MovieDetailPresenterProtocol {

    weak var view: MovieDetailViewProtocol?

    private let movie: Movie

    init(movie: Movie) {
        self.movie = movie
    }

    func viewDidLoad() {
        view?.displayMovie(
            movie,
            shouldShowRatings: FirebaseRemoteConfigManager.shared.showMovieRatings
        )
    }

}
