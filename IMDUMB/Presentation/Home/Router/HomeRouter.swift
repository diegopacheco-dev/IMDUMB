//
//  HomeRouter.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 18/05/26.
//

import Foundation
import UIKit

protocol HomeRouterProtocol {
    
    func navigateToDetail(movie: Movie)
    
}

final class HomeRouter: HomeRouterProtocol {
    
    weak var viewController:
    UIViewController?
    
    static func createModule()
    -> HomeViewController {
        
        let apiClient = APIClient()
        let repository = MovieRepositoryImpl(apiClient: apiClient )
        let fetchGenresUseCase = FetchGenresUseCase(repository: repository)
        let fetchMoviesUseCase = FetchMoviesByCategoryUseCase(repository: repository)
        let router = HomeRouter()
        let presenter =
        HomePresenter(
            fetchGenresUseCase:
                fetchGenresUseCase,
            fetchMoviesByCategoryUseCase:
                fetchMoviesUseCase,
            router: router
        )
        let viewController = HomeViewController()
        viewController.presenter = presenter
        presenter.view = viewController
        router.viewController = viewController
        return viewController
    }
    
    func navigateToDetail(
        movie: Movie
    ) {
        
//        let detailViewController =
//        DetailViewController(
//            movie: movie
//        )
//        
//        viewController?
//            .navigationController?
//            .pushViewController(
//                detailViewController,
//                animated: true
//            )
    }
}
