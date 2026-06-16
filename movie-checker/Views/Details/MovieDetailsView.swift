import SwiftUI

struct MovieDetailsView: View {

    let movie: Movie

    @EnvironmentObject var favoritesVM: FavoritesViewModel

    private var posterURL: URL? {
        guard let path = movie.posterPath else { return nil }
        return URL(string: "https://image.tmdb.org/t/p/w500\(path)")
    }

    var body: some View {

        ScrollView {

            VStack(alignment: .leading, spacing: 16) {

                // Poster
                AsyncImage(url: posterURL) { image in
                    image
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    ProgressView()
                }
                .frame(height: 420)
                .clipped()

                // Title + rating
                VStack(alignment: .leading, spacing: 8) {

                    Text(movie.title)
                        .font(.title)
                        .bold()

                    Text("⭐️ \(movie.voteAverage, specifier: "%.1f") / 10")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding(.horizontal)

                // Overview
                Text(movie.overview)
                    .font(.body)
                    .padding(.horizontal)

                // Favorite button
                Button {

                    toggleFavorite()

                } label: {

                    HStack(spacing: 10) {

                        Image(systemName: favoritesVM.isFavorite(movie)
                              ? "star.slash.fill"
                              : "star.fill")

                        Text(favoritesVM.isFavorite(movie)
                             ? "Remove from Favorites"
                             : "Add to Favorites")
                            .fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        favoritesVM.isFavorite(movie)
                        ? Color.red.opacity(0.15)
                        : Color.yellow.opacity(0.2)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .padding(.horizontal)

                Spacer(minLength: 30)
            }
        }
        .navigationTitle("Details")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            AnalyticsService.shared.logMovieOpened(movie)
        }
    }

    // MARK: - Logic

    private func toggleFavorite() {

        if favoritesVM.isFavorite(movie) {
            favoritesVM.remove(movie)
        } else {
            favoritesVM.add(movie)
        }
    }
}
