//
//  NetworkError.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 17/05/26.
//

import Foundation

enum NetworkError: Error {

    case invalidURL
    case decodingError
    case unauthorized
    case serverError
    case unknown
    
}
