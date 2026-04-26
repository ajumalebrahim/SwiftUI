//
//  PostRepository.swift
//  SwiftUITesting
//
//  Created by Ajumal Ebrahim on 26/04/2026.
//

protocol PostRepository {
    func fetchPosts() async throws -> [Post]
}
