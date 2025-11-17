
//

import SwiftUI // Only import SwiftUI, which includes all necessary components

struct Settings: View {

    @State var isDarkModeEnabled: Bool = true
    @State var downloadViaWifiEnabled: Bool = false

    var body: some View {
        NavigationView {
            Form {
                // User Profile Section
                Group {
                    VStack { // Changed HStack to VStack as per your original layout logic
                        Image("UserProfile") // Use Image("ImageName") for images from Assets.xcassets
                            .resizable()
                            .aspectRatio(contentMode: .fill) // Use .fill to ensure the image covers the frame
                            .frame(width: 100, height: 100)
                            .clipShape(Circle()) // Make it circular, common for profile pictures
                            .overlay(Circle().stroke(Color.gray, lineWidth: 2)) // Add a border
                            .shadow(radius: 5) // Add a subtle shadow

                        Text("Lubelihle Ndlovu")
                            .font(.title)
                        Text("lihlendlovu@gmail.com")
                            .font(.subheadline)
                            .foregroundColor(.gray)

                        // Using a ZStack for the button to apply background and cornerRadius more cleanly
                        Button(action: {
                            print("Edit Profile tapped")
                            // Add navigation or present an edit view here later
                        }) {
                            Text("Edit Profile")
                                .frame(minWidth: 0, maxWidth: .infinity)
                                .font(.system(size: 18))
                                .padding()
                                .foregroundColor(.white)
                                .background(Color.blue) // Apply background directly to the Text
                                .cornerRadius(25) // Apply corner radius directly to the Text
                        }
                        .padding(.horizontal) // Add horizontal padding to the button to prevent it from stretching to edges
                        .padding(.vertical, 10) // Add some vertical padding below the button
                    }
                    .frame(maxWidth: .infinity) // Center the VStack content horizontally
                    .listRowBackground(Color.clear) // To remove default Form row background from this section
                }

                // CONTENT Section
                Section(header: Text("CONTENT")) { // No need for `content:` label
                    SettingRow(imageName: "Favorite", title: "Favorites")
                    SettingRow(imageName: "Download", title: "Downloads")
                }

                // PREFERENCES Section
                Section(header: Text("PREFERENCES")) {
                    SettingRow(imageName: "Language", title: "Language")

                    HStack {
                        Image("DarkMode")
                            .resizable()
                            .frame(width: 25, height: 25) // Standard icon size
                        Toggle(isOn: $isDarkModeEnabled) {
                            Text("Dark Mode")
                        }
                    }

                    HStack {
                        Image("DownloadViaWifi")
                            .resizable()
                            .frame(width: 25, height: 25) // Standard icon size
                        Toggle(isOn: $downloadViaWifiEnabled) {
                            Text("Only Download via Wi-Fi")
                        }
                    }

                    SettingRow(imageName: "PlayInBackground", title: "Play in Background")
                }
            }
            .navigationTitle("Settings") // Use .navigationTitle on the Form or NavigationView directly
            .navigationBarTitleDisplayMode(.inline) // Makes the title display inline, a common style for settings
        }
    }
}

// MARK: - Reusable SettingRow View
// Extracted common row layout into a separate struct for better reusability and cleaner code.
struct SettingRow: View {
    let imageName: String
    let title: String

    var body: some View {
        HStack {
            Image(imageName)
                .resizable()
                .frame(width: 25, height: 25) // Standard icon size for consistent appearance
            Text(title)
        }
    }
}

// MARK: - Preview Provider
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
