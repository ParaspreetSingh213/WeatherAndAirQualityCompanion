import Foundation

struct WeatherResponse: Codable {
    let current: CurrentWeather
    let daily: DailyWeather
    let hourly: HourlyWeather
}

struct CurrentWeather: Codable {
    let time: String
    let temperature_2m: Double?
    let apparent_temperature: Double?
    let weather_code: Int?
    let relative_humidity_2m: Int?
    let wind_speed_10m: Double?
}

struct DailyWeather: Codable {
    let temperature_2m_max: [Double?]
    let temperature_2m_min: [Double?]
}

struct HourlyWeather: Codable {
    let time: [String]
    let temperature_2m: [Double?]
    let weather_code: [Int?]
    let precipitation_probability: [Int?]
}

struct ForecastHour: Identifiable {
    let id: Int
    let time: String
    let temperature: Double?
    let weatherCode: Int?
    let precipitation: Int?
}

extension WeatherResponse {

    var upcomingHours: [ForecastHour] {

        let start = hourly.time.firstIndex {
            $0 >= current.time
        } ?? hourly.time.count

        let end = min(
            start + 8,
            hourly.time.count,
            hourly.temperature_2m.count,
            hourly.weather_code.count,
            hourly.precipitation_probability.count
        )

        guard start < end else { return [] }

        return (start..<end).map { index in
            ForecastHour(
                id: index,
                time: String(hourly.time[index].suffix(5)),
                temperature: hourly.temperature_2m[index],
                weatherCode: hourly.weather_code[index],
                precipitation: hourly.precipitation_probability[index]
            )
        }
    }
}
