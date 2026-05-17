//
//  APIClientProtocol.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 17/05/26.
//

protocol APIClientProtocol {

    func request<T: Decodable>(
        endpoint: Endpoint
    ) async throws -> T
    
}
