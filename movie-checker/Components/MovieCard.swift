import SwiftUI

struct MovieCard: View {

    let movie: Movie

    private var posterURL: URL? {

        guard let path = movie.posterPath else {
            return nil
        }

        return URL(
            string:
            "https://image.tmdb.org/t/p/w500\(path)"
        )
    }

    var body: some View {

        HStack(alignment: .top) {

            AsyncImage(url: posterURL) { image in

                image
                    .resizable()
                    .scaledToFill()

            } placeholder: {

                ProgressView()
            }
            .frame(width: 100, height: 150)
            .clipShape(RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 8) {

                Text(movie.title)
                    .font(.headline)

                Text(movie.overview)
                    .lineLimit(4)
                    .font(.caption)

                Text("⭐️ \(movie.voteAverage, specifier: "%.1f")")
            }

            Spacer()
        }
        .padding()
    }
}
