//
//  PostListView.swift
//  SwiftUITesting
//
//  Created by Ajumal Ebrahim on 25/04/2026.
//

import SwiftUI

struct PostListView: View {

    @State var viewModel = PostListViewModel()

    var body: some View {
        NavigationStack {
            switch viewModel.viewState {
            case .loading:
                ProgressView()
            case .loaded:
                List(viewModel.posts) { post in
                    VStack(alignment: .leading, spacing: 8) {
                        Text(post.title)
                            .font(.title3)
                            .fontWeight(.bold)
                        Text(post.body)
                            .font(.body)
                            .fontWeight(.regular)
                    }
                }
                .listStyle(.plain)
                .navigationBarTitle("Posts")
            case .error(let string,  _):
                Text(string)
            }



        }.task {
            await viewModel.fetchPosts()
        }
        .refreshable {
            await viewModel.fetchPosts()
        }

    }
}

#Preview {
    PostListView()
}
