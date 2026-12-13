import Foundation

struct AirQualityResponse: Codable {
    let current: AirQuality
}

struct AirQuality: Codable {
    let time: String
    let us_aqi: Int?
    let pm2_5: Double?
    let pm10: Double?

    var category: String {
        guard let aqi = us_aqi, aqi >= 0 else {
            return "Unavailable"
        }

        switch aqi {
        case 0...50:
            return "Good"
        case 51...100:
            return "Moderate"
        case 101...150:
            return "Unhealthy for Sensitive Groups"
        case 151...200:
            return "Unhealthy"
        case 201...300:
            return "Very Unhealthy"
        default:
            return "Hazardous"
        }
    }
}
