import SwiftUI

struct SettingsView: View {

    @AppStorage("isDarkMode") private var isDarkMode = false
    
    var body: some View {

        Form {

            Section("Appearance") {

                Toggle(
                    "Dark Mode",
                    isOn: $isDarkMode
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
