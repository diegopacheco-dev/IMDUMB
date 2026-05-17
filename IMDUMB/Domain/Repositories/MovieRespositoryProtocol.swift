//
//  MovieRespositoryProtocol.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 17/05/26.
//

import Foundation

protocol MovieRepositoryProtocol {

    func fetchGenres() async throws -> [Genre]
    func fetchMovies(genreId: Int) async throws -> [Movie]
    
}
