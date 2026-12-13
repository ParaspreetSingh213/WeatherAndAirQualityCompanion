import Foundation

struct WeatherSummary: Codable {

    let city: String
    let temperature: String
    let condition: String
    let symbol: String
    let airQuality: String
    let updated: Date

    static let placeholder = WeatherSummary(
        city: "Select a City",
        temperature: "--",
        condition: "Open the Weather Companion app",
        symbol: "cloud.sun",
        airQuality: "Unavailable",
        updated: Date()
    )
}
