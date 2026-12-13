import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Image(systemName: "cloud.sun.fill")
                    .font(.system(size: 80))
                    .foregroundStyle(.blue)

                Text("Weather and Air Quality")
                    .font(.title)
                    .bold()

                Text("Explore weather conditions around the world.")
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.secondary)

                Text("Paraspreet Singh")
                    .font(.caption)
            }
            .padding()
            .navigationTitle("City Explorer")
        }
    }
}
