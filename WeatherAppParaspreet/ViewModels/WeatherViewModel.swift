import Foundation
import Combine

@MainActor
class WeatherViewModel: ObservableObject {

    @Published var lastUpdated: Date?

    @Published var searchText = ""
    @Published var cities: [City] = []
    @Published var selectedCity: City?
    @Published var weather: WeatherResponse?
    @Published var airQuality: AirQualityResponse?

    @Published var isSearching = false
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var airQualityError: String?

    private let service = WeatherService()
    private var searchID = UUID()
    private var weatherID = UUID()

    func searchCities() async {

        let id = UUID()
        searchID = id

        let name = searchText.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        cities = []
        errorMessage = nil

        guard !name.isEmpty else {
            isSearching = false
            errorMessage = "Please enter a city name."
            return
        }

        isSearching = true

        defer {
            if searchID == id {
                isSearching = false
            }
        }

        do {
            let results = try await service.searchCities(name: name)

            guard searchID == id else { return }

            cities = results

            if cities.isEmpty {
                errorMessage = "No matching cities found."
            }
        } catch {
            guard searchID == id else { return }
            errorMessage = error.localizedDescription
        }
    }

    func selectCity(_ city: City) {

        searchID = UUID()
        weatherID = UUID()

        selectedCity = city
        searchText = city.name

        cities = []
        weather = nil
        lastUpdated = nil
        airQuality = nil

        errorMessage = nil
        airQualityError = nil

        isSearching = false
        isLoading = true

        Task {
            await loadWeather(for: city)
        }
    }

    func loadWeather(for city: City) async {

        guard selectedCity?.id == city.id else { return }

        let id = UUID()
        weatherID = id

        isLoading = true
        errorMessage = nil
        airQualityError = nil

        defer {
            if weatherID == id {
                isLoading = false
            }
        }

        do {
            let result = try await service.getWeather(for: city)

            guard weatherID == id else { return }

            weather = result
            lastUpdated = Date()

        } catch {
            guard weatherID == id else { return }
            errorMessage = error.localizedDescription
        }

        do {
            let result = try await service.getAirQuality(for: city)

            guard weatherID == id else { return }

            airQuality = result

        } catch {
            guard weatherID == id else { return }
            airQualityError = "Air quality is currently unavailable."
        }
    }

    func refreshWeather() async {
        guard let city = selectedCity else { return }
        await loadWeather(for: city)
    }
}
