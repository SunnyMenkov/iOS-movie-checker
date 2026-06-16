import Foundation

final class MovieService {

    private let apiKey = Secrets.tmdbApiKey

    func fetchPopularMovies() async throws -> [Movie] {

        let urlString =
        "https://api.themoviedb.org/3/movie/popular?api_key=\(apiKey)"
        
        print(urlString)

        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }

        let (data, _) = try await URLSession.shared.data(from: url)

        let response = try JSONDecoder().decode(
            MovieResponse.self,
            from: data
        )

        return response.results
    }
    
    func searchMovies(query: String) async throws -> [Movie] {

        guard let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) else {
            return []
        }

        let urlString =
        "https://api.themoviedb.org/3/search/movie?api_key=\(apiKey)&query=\(encodedQuery)"

        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }

        let (data, _) = try await URLSession.shared.data(from: url)

        let response = try JSONDecoder().decode(MovieResponse.self, from: data)

        return response.results
    }
}
