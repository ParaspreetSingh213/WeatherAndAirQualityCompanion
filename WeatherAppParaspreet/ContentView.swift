import SwiftUI

struct ContentView: View {

    @StateObject private var viewModel = WeatherViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {

                    CitySearchView(viewModel: viewModel)

                    FavouriteView(viewModel: viewModel)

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

                    if let updated = viewModel.lastUpdated {
                        HStack {
                            Image(systemName: "clock.arrow.circlepath")

                            Text("Last fetched: " +
                                 updated.formatted(
                                    date: .abbreviated,
                                    time: .shortened
                                 ))
                        }
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    }

                    if let weather = viewModel.weather {
                        Text("Weather data time: " +
                             weather.current.time.replacingOccurrences(
                                of: "T", with: " "
                             ) + " (city local time)")
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }

                    Text("Weather data: Open-Meteo")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .padding()
            }
            .refreshable {
                await viewModel.refreshWeather()
            }
            .navigationTitle("City Explorer")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        Task {
                            await viewModel.refreshWeather()
                        }
                    } label: {
                        Image(systemName: "arrow.clockwise")
                    }
                    .disabled(
                        viewModel.selectedCity == nil ||
                        viewModel.isLoading
                    )
                    .accessibilityLabel("Refresh Weather")
                }
            }
        }
    }
}
