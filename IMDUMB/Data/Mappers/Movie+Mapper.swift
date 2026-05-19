//
//  Movie+Mapper.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 17/05/26.
//

import Foundation

extension MovieDTO {

    func toDomain() -> Movie {
        Movie(
            id: id,
            title: title,
            posterURL: posterPath.flatMap { path in
                URL(string: Environment.imageBaseURL + path)
            },
            releaseDate: releaseDate,
            voteAverage: voteAverage,
            description: overview,
            voteCount: voteCount
        )
    }
    
}
