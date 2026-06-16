import Foundation
//import FirebaseCore
import FirebaseAnalytics

final class AnalyticsService {

    static let shared = AnalyticsService()

    private init() {}

    func logMovieOpened(_ movie: Movie) {

        Analytics.logEvent("movie_opened", parameters: [
            "movie_id": movie.id,
            "movie_title": movie.title
        ])
    }

    func logSearch(_ query: String) {

        Analytics.logEvent("movie_search", parameters: [
            "query": query
        ])
    }

    func logFavoriteAdded(_ movie: Movie) {

        Analytics.logEvent("favorite_added", parameters: [
            "movie_id": movie.id,
            "movie_title": movie.title
        ])
    }
}
