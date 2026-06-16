import SwiftUI

struct SettingsView: View {

    @State private var darkMode = false

    var body: some View {

        Form {

            Section("Appearance") {

                Toggle(
                    "Dark Mode",
                    isOn: $darkMode
                )
            }

            Section("About") {

                Text("Movie Explorer")
                Text("Version 1.0")
            }
        }
        .navigationTitle("Settings")
    }
}

#Preview {
    SettingsView()
}
