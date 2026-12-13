import Foundation

enum WeatherError: LocalizedError {
    case invalidURL
    case invalidResponse
    case requestFailed

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Unable to create the request."
        case .invalidResponse:
            return "Invalid response from the server."
        case .requestFailed:
            return "Unable to retrieve data. Please try again."
        }
    }
}

class WeatherService {

    func fetch<T: Decodable>(
        from endpoint: String,
        parameters: [String: String]
    ) async throws -> T {

        guard var components = URLComponents(string: endpoint) else {
            throw WeatherError.invalidURL
        }

        components.queryItems = parameters.map {
            URLQueryItem(name: $0.key, value: $0.value)
        }

        guard let url = components.url else {
            throw WeatherError.invalidURL
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let response = response as? HTTPURLResponse else {
            throw WeatherError.invalidResponse
        }

        guard response.statusCode == 200 else {
            throw WeatherError.requestFailed
        }

        return try JSONDecoder().decode(T.self, from: data)
    }

    func searchCities(name: String) async throws -> [City] {

        let response: CitySearchResponse = try await fetch(
            from: "https://geocoding-api.open-meteo.com/v1/search",
            parameters: [
                "name": name,
                "count": "10",
                "language": "en",
                "format": "json"
            ]
        )

        return response.results ?? []
    }
}

extension WeatherService {

    func getWeather(for city: City) async throws -> WeatherResponse {

        try await fetch(
            from: "https://api.open-meteo.com/v1/forecast",
            parameters: [
                "latitude": String(city.latitude),
                "longitude": String(city.longitude),
                "current": "temperature_2m,apparent_temperature,weather_code,relative_humidity_2m,wind_speed_10m",
                "daily": "temperature_2m_max,temperature_2m_min",
                "hourly": "temperature_2m,weather_code,precipitation_probability",
                "timezone": "auto",
                "forecast_days": "2"
            ]
        )
    }
}

extension WeatherService {

    func getAirQuality(for city: City) async throws -> AirQualityResponse {

        try await fetch(
            from: "https://air-quality-api.open-meteo.com/v1/air-quality",
            parameters: [
                "latitude": String(city.latitude),
                "longitude": String(city.longitude),
                "current": "us_aqi,pm2_5,pm10",
                "timezone": "auto"
            ]
        )
    }
}
