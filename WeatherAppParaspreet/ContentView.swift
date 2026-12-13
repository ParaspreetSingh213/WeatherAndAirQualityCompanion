import SwiftUI

struct ContentView: View {

    @StateObject private var viewModel = WeatherViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {

                    CitySearchView(viewModel: viewModel)

                    if let error = viewModel.errorMessage {
                        Text(error)
                            .foregroundStyle(.red)
                    }

                    if let city = viewModel.selectedCity {
                        Image(systemName: "location.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.blue)

                        Text(city.name)
                            .font(.largeTitle)
                            .bold()

                        Text(city.fullName)
                            .foregroundStyle(.secondary)

                    } else {
                        ContentUnavailableView(
                            "Search for a City",
                            systemImage: "cloud.sun",
                            description: Text(
                                "Select a city to view its weather."
                            )
                        )
                    }
                }
                .padding()
            }
            .navigationTitle("City Explorer")
        }
    }
}
