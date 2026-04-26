//
//  PostListViewModel.swift
//  SwiftUITesting
//
//  Created by Ajumal Ebrahim on 25/04/2026.
//

import Foundation

enum ViewState {
    case loading
    case loaded
    case error(string: String, error: Error)
}

@Observable
class PostListViewModel {

    var posts: [Post] = []
    var viewState: ViewState = .loading

    private var postListRepository: PostRepository

    init(postListRepository: PostRepository = PostRepositoryImpl()) {
        self.postListRepository = postListRepository
    }

    func fetchPosts() async  {
        viewState = .loading
        do {
            posts = try await postListRepository.fetchPosts()
            viewState = .loaded
        } catch {
            if let error = error as? NetworkError {
                switch error {
                case .decodingError:
                    // TODO
                case .invalidURL:
                    // TODO
                case .networkError:
                    // TODO
                }
            }

            // TODO: Handle error
            viewState = .error(string: "Error fetching posts", error: error)
        }
    }


}
