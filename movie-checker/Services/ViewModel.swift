import Foundation

@MainActor
final class HomeViewModel: ObservableObject {

    @Published var movies: [Movie] = []

    @Published var isLoading = false

    @Published var errorMessage: String?

    private let service = MovieService()

    func loadMovies() async {

        isLoading = true

        do {

            movies = try await service.fetchPopularMovies()

        } catch {

            errorMessage = error.localizedDescription
        }

        isLoading = false
    }
}
