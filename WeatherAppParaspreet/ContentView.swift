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

                        if let city = viewModel.selectedCity {
                            Button("Retry Weather") {
                                Task {
                                    await viewModel.loadWeather(for: city)
                                }
                            }
                        }

                        Button("Retry Search") {
                            Task {
                                await viewModel.searchCities()
                            }
                        }
                    }

                    if viewModel.isLoading {
                        ProgressView("Loading weather...")
                            .padding()
                    }

                    if let city = viewModel.selectedCity,
                       let weather = viewModel.weather {

                        CurrentWeatherView(
                            city: city,
                            weather: weather
                        )

                    } else if viewModel.selectedCity == nil {

                        ContentUnavailableView(
                            "Search for a City",
                            systemImage: "cloud.sun",
                            description: Text(
                                "Select a city to view its weather."
                            )
                        )
                    }

                    if let weather = viewModel.weather {
                        ForecastView(hours: weather.upcomingHours)
                    }

                    if let airQuality = viewModel.airQuality {
                        AirQualityView(airQuality: airQuality.current)
                    }

                    if let error = viewModel.airQualityError {
                        Text(error)
                            .foregroundStyle(.red)

                        if let city = viewModel.selectedCity {
                            Button("Retry Air Quality") {
                                Task {
                                    await viewModel.loadWeather(for: city)
                                }
                            }
                        }
                    }

                    Text("Weather data: Open-Meteo")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .padding()
            }
            .navigationTitle("City Explorer")
        }
    }
}
