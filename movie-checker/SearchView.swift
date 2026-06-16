import SwiftUI

struct SearchView: View {

    @State private var searchText = ""

    var body: some View {

        VStack {

            Text("Search Movies")
                .font(.title)

            TextField(
                "Movie name",
                text: $searchText
            )
            .textFieldStyle(.roundedBorder)
            .padding()
        }
        .navigationTitle("Search")
    }
}

#Preview {
    SearchView()
}
