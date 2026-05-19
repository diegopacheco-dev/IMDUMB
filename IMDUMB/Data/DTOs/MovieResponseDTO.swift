//
//  MovieResponseDTO.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 17/05/26.
//

import Foundation

struct MovieResponseDTO: Decodable {
    
    let results: [MovieDTO]
    
}

struct MovieDTO: Decodable {

    let id: Int
    let title: String
    let overview: String
    let posterPath: String?
    let backdropPath: String?
    let releaseDate: String
    let voteAverage: Double
    let voteCount: Int
    let genres: [Int]

    enum CodingKeys: String, CodingKey {

        case id
        case title
        case overview
        case genres = "genre_ids"
        case posterPath = "poster_path"
        case backdropPath = "backdrop_path"
        case releaseDate = "release_date"
        case voteAverage = "vote_average"
        case voteCount = "vote_count"
    }
    
}
