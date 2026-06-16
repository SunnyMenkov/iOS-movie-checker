import SwiftUI

struct HomeView: View {

    @StateObject private var viewModel = HomeViewModel()

    var body: some View {

        NavigationStack {

            Group {

                if viewModel.isLoading {

                    ProgressView()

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
            .navigationTitle("Popular Movies")
            .task {
                await viewModel.loadMovies()
            }
            .refreshable {
                await viewModel.loadMovies()
            }
            .alert(
                "Error",
                isPresented: Binding(
                    get: { viewModel.errorMessage != nil },
                    set: { _ in viewModel.errorMessage = nil }
                )
            ) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(viewModel.errorMessage ?? "")
            }
        }
    }
}
