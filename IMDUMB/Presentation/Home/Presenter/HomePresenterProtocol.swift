//
//  HomePresenterProtocol.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 17/05/26.
//

import Foundation

protocol HomePresenterProtocol {

    var view: HomeViewProtocol? { get set }
    var numberOfGenres: Int { get }
    var shouldShowMovieRatings: Bool { get }
    
    func viewDidLoad()
    func genre(at index: Int) -> Genre
    func movies(for genreId: Int) -> [Movie]
    func fetchMovies(at index: Int, genre: Genre) async
    func loadingState(for genreId: Int) -> GenreLoadingState?
    func goToMovie(_ movie: Movie)
    
}
