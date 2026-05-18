//
//  HomePresenter.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 17/05/26.
//

import Foundation

enum HomeState {
    case loading
    case loaded
    case error(String)
}

enum GenreLoadingState {
    
    case loading
    case loaded
    case error(String)
    
}

final class HomePresenter {
    
    weak var view: HomeViewProtocol?
    
    private let fetchGenresUseCase: FetchGenresUseCase
    private let fetchMoviesByCategoryUseCase: FetchMoviesByCategoryUseCase
    private let router: HomeRouterProtocol
    
    private(set) var genres: [Genre] = []
    private(set) var moviesCache: [Int: [Movie]] = [:]
    private(set) var genreStates: [Int: GenreLoadingState] = [:]
    private(set) var homeState: HomeState = .loading
    
    var shouldShowMovieRatings: Bool {
        FirebaseRemoteConfigManager.shared.showMovieRatings
    }
    
    init(
        fetchGenresUseCase: FetchGenresUseCase,
        fetchMoviesByCategoryUseCase: FetchMoviesByCategoryUseCase,
        router: HomeRouterProtocol
    ) {
        self.fetchGenresUseCase = fetchGenresUseCase
        self.fetchMoviesByCategoryUseCase = fetchMoviesByCategoryUseCase
        self.router = router
    }
    
    var numberOfGenres: Int {
        genres.count
    }
    
    func viewDidLoad() {
        Task {
            homeState = .loading
            view?.reloadHomeState()
            do {
                genres = try await fetchGenresUseCase.execute()
                homeState = .loaded
            } catch {
                homeState = .error("Error al cargar los géneros")
            }
            view?.reloadGenres()
        }
    }
    
}

extension HomePresenter: HomePresenterProtocol {
    
    func genre(at index: Int) -> Genre {
        genres[index]
    }
    
    func movies(for genreId: Int) -> [Movie] {
        moviesCache[genreId] ?? []
    }
    
    func fetchMovies(at index: Int, genre: Genre) async {
        if moviesCache[genre.id] != nil { return }
        if case .loading = genreStates[genre.id] { return }
        genreStates[genre.id] = .loading
        view?.reloadGenre(at: index)
        do {
            let movies = try await fetchMoviesByCategoryUseCase.execute(genreId: genre.id)
            moviesCache[genre.id] = movies
            genreStates[genre.id] = .loaded
        } catch {
            genreStates[genre.id] = .error("Error al cargar las películas")
        }
        view?.reloadGenre(at: index)
    }
    
    func loadingState(for genreId: Int) -> GenreLoadingState? {
        genreStates[genreId]
    }
    
    func goToMovie(_ movie: Movie) {
        router.navigateToDetail(movie: movie)
    }
    
}
