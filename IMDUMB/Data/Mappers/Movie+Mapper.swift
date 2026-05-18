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
            posterPath: posterPath ?? "",
            releaseDate: releaseDate,
            voteAverage: voteAverage,
            description: overview
        )
    }
    
}
