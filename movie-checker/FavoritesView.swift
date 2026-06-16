import SwiftUI

struct FavoritesView: View {

    var body: some View {

        VStack {

            Image(systemName: "star.fill")
                .font(.system(size: 80))

            Text("Favorites")
                .font(.largeTitle)
        }
        .navigationTitle("Favorites")
    }
}

#Preview {
    FavoritesView()
}
