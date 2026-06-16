import SwiftUI

struct SearchView: View {

    @StateObject private var viewModel = SearchViewModel()

    var body: some View {

        NavigationStack {

            Group {

                if viewModel.isLoading {

                    ProgressView()

                } else if viewModel.movies.isEmpty {

                    VStack {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 60))
                            .foregroundStyle(.secondary)

                        Text("Search movies")
                            .foregroundStyle(.secondary)
                    }

                } else {

                    List(viewModel.movies) { movie in

                        NavigationLink {

                            MovieDetailsView(movie: movie)

                        } label: {

                            MovieCard(movie: movie)
                        }
                    }
                }
            }
            .navigationTitle("Search")
            .searchable(text: Binding(
                get: { viewModel.query },
                set: { viewModel.onQueryChange($0) }
            ))
        }
    }
}
