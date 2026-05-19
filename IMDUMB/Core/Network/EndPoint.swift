//
//  EndPoint.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 17/05/26.
//

import Foundation
import Alamofire

enum Endpoint {

    case genres
    case moviesByGenre(Int)
    case movieDetail(String)
    case images(Int)
    case actors(Int)

    var path: String {
        
        switch self {
        case .genres:
            return "/genre/movie/list"
        case .moviesByGenre(_):
            return "/discover/movie"
        case .movieDetail(let movieId):
            return "/movie/\(movieId)"
        case .images(let movieId):
            return "/movie/\(movieId)/images"
        case .actors(let movieId):
            return "/movie/\(movieId)/credits"
        }
        
    }

    var method: HTTPMethod {
        .get
    }

    var headers: HTTPHeaders {
        [
            "Authorization":
                "Bearer \(Environment.bearerToken)",
            "Content-Type":
                "application/json"
        ]
    }
    
    var parameters: Parameters? {
        switch self {
        case .moviesByGenre(let genreId):
            return [
                "with_genres": genreId
            ]
        default:
            return nil
        }
    }

    var url: String {
        Environment.baseURL + path
    }
    
}
