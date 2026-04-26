//
//  NetworkManger.swift
//  SwiftUITesting
//
//  Created by Ajumal Ebrahim on 26/04/2026.
//

import Foundation

final class NetworkManger {

    static let shared = NetworkManger()

    private init() {}

    func fetchPosts() async throws -> [Post] {

        guard let url = URL(string: URLConstants.posts) else {
            throw NetworkError.invalidURL
        }

        let (data, respone) = try await URLSession.shared.data(from: url)

        let httpResponse = respone as! HTTPURLResponse

        guard (200..<300).contains(httpResponse.statusCode) else {
            throw NetworkError.networkError
        }

        do {
            let postRespone = try JSONDecoder().decode(PostRespone.self, from: data)
            return postRespone.posts
        } catch {
            throw NetworkError.decodingError
        }
    }
}
