import Foundation

@MainActor
final class SearchViewModel: ObservableObject {

    @Published var query: String = ""
    @Published var movies: [Movie] = []
    @Published var isLoading = false

    private let service = MovieService()

    private var searchTask: Task<Void, Never>?

    func onQueryChange(_ newValue: String) {

        query = newValue

        searchTask?.cancel()

        guard !newValue.isEmpty else {
            movies = []
            return
        }

        searchTask = Task {

            // debounce
            try? await Task.sleep(nanoseconds: 400_000_000)

            await search()
        }
    }

    private func search() async {

        isLoading = true

        AnalyticsService.shared.logSearch(query)

        do {
            movies = try await service.searchMovies(query: query)
        } catch {
            print(error)
        }

        isLoading = false
    }
}
