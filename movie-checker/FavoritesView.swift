import SwiftUI

struct FavoritesView: View {

    @EnvironmentObject var favoritesVM: FavoritesViewModel

    var body: some View {

        NavigationStack {

            if favoritesVM.favorites.isEmpty {

                VStack(spacing: 12) {
                    Image(systemName: "star")
                        .font(.system(size: 70))
                        .foregroundStyle(.secondary)

                    Text("No Favorites Yet")
                        .font(.title3)
                        .foregroundStyle(.secondary)
                }
                .navigationTitle("Favorites")

            } else {

                List {

                    ForEach(favoritesVM.favorites) { movie in

                        NavigationLink {

                            MovieDetailsView(movie: movie)

                        } label: {

                            MovieCard(movie: movie)
                        }
                    }
                    .onDelete { indexSet in
                        indexSet.forEach { index in
                            let movie = favoritesVM.favorites[index]
                            favoritesVM.remove(movie)
                        }
                    }
                }
                .navigationTitle("Favorites")
            }
        }
    }
}
