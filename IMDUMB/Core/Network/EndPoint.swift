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
    case moviesByGenre(String)
    case movieDetail(String)

    var path: String {
        
        switch self {
        case .genres:
            return "\(Environment.baseURL)/genre/movie/list"
        case .moviesByGenre(_):
            return "\(Environment.baseURL)/discover/movie"
        case .movieDetail(let movieID):
            return "\(Environment.baseURL)/movie/\(movieID)"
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
        case .genres:
            return nil
        case .moviesByGenre(let genreId):
            return [
                "with_genres": genreId
            ]
        case .movieDetail(_):
            return nil
        }
    }

    var url: String {
        Environment.baseURL + path
    }
    
}
