//
//  Post.swift
//  SwiftUITesting
//
//  Created by Ajumal Ebrahim on 25/04/2026.
//


struct Post: Identifiable, Codable {
    let id: Int
    let title: String
    let body: String
}


struct PostRespone : Codable {
    let posts: [Post]
}
