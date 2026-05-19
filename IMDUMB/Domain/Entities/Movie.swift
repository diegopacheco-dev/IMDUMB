//
//  Movie.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 17/05/26.
//

import Foundation

struct Movie {
    
    let id: Int
    let title: String
    let posterURL: URL?
    let releaseDate: String
    let voteAverage: Double
    let description: String
    let voteCount: Int
    
}

struct MovieImage {
    
    let url: URL
    
}
