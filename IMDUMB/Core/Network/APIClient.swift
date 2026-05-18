//
//  APIClient.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 17/05/26.
//

import Alamofire
import Foundation

final class APIClient: APIClientProtocol {

    func request<T: Decodable>(endpoint: Endpoint) async throws -> T {
        return try await withCheckedThrowingContinuation {
            continuation in
            AF.request(
                endpoint.url,
                method: endpoint.method,
                parameters: endpoint.parameters,
                headers: endpoint.headers
            )
            .validate()
            .responseDecodable(of: T.self) { response in
                switch response.result {
                case .success(let data):
                    print("✅ \(endpoint.url) → \(data)")
                    continuation.resume(returning: data)
                case .failure(let error):
                    print("❌ \(endpoint.url) → \(error)")
                    continuation.resume(throwing: NetworkError.serverError)
                }
            }
        }
    }
    
}
