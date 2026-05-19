//
//  MovieActors.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 19/05/26.
//

import Foundation

struct MovieActorsDTO: Decodable {
    
    let actors: [MovieActorDTO]
    
}

struct MovieActorDTO: Decodable {
    let id: Int
    let name: String
    let character: String
    let profilePath: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case character
        case profilePath = "profile_path"
    }
}
