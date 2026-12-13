import Foundation

struct WeatherResponse: Codable {
    let current: CurrentWeather
    let daily: DailyWeather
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
