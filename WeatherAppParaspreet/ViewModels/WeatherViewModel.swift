import Foundation
import Combine

@MainActor
class WeatherViewModel: ObservableObject {

    @Published var weather: WeatherResponse?
    @Published var isLoading = false

    private var weatherID = UUID()

    @Published var searchText = ""
    @Published var cities: [City] = []
    @Published var selectedCity: City?
    @Published var isSearching = false
    @Published var errorMessage: String?

    private let service = WeatherService()
    private var searchID = UUID()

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
        isSearching = false
        selectedCity = city
        weatherID = UUID()
        weather = nil
        isLoading = true

        Task {
            await loadWeather(for: city)
        }
        searchText = city.name
        cities = []
        errorMessage = nil
    }

    func loadWeather(for city: City) async {

        guard selectedCity?.id == city.id else { return }

        let id = UUID()
        weatherID = id

        isLoading = true
        errorMessage = nil

        defer {
            if weatherID == id {
                isLoading = false
            }
        }

        do {
            let result = try await service.getWeather(for: city)

            guard weatherID == id else { return }

            weather = result
        } catch {
            guard weatherID == id else { return }
            errorMessage = error.localizedDescription
        }
    }
}
