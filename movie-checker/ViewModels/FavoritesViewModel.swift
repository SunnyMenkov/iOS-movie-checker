import Foundation

@MainActor
final class FavoritesViewModel: ObservableObject {

    @Published var favorites: [Movie] = []

    private let key = "favorites_movies"

    init() {
        load()
    }

    func add(_ movie: Movie) {

        if favorites.contains(where: { $0.id == movie.id }) {
            return
        }

        favorites.append(movie)
        save()

        AnalyticsService.shared.logFavoriteAdded(movie)
    }

    func remove(_ movie: Movie) {

        favorites.removeAll { $0.id == movie.id }
        save()
    }

    func isFavorite(_ movie: Movie) -> Bool {
        favorites.contains { $0.id == movie.id }
    }

    // MARK: - Persistence

    private func save() {

        if let encoded = try? JSONEncoder().encode(favorites) {
            UserDefaults.standard.set(encoded, forKey: key)
        }
    }

    private func load() {

        guard let data = UserDefaults.standard.data(forKey: key),
              let decoded = try? JSONDecoder().decode([Movie].self, from: data)
        else {
            return
        }

        favorites = decoded
    }
}
