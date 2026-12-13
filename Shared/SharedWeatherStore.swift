import Foundation

struct SharedWeatherStore {

    static let groupID =
        "group.com.paraspreet.WeatherAppParaspreet"

    private static let key = "sharedWeatherSummary"

    static func save(_ summary: WeatherSummary) {

        guard let defaults = UserDefaults(
            suiteName: groupID
        ) else {
            return
        }

        if let data = try? JSONEncoder().encode(summary) {
            defaults.set(data, forKey: key)
        }
    }

    static func load() -> WeatherSummary? {

        guard let defaults = UserDefaults(
            suiteName: groupID
        ),
        let data = defaults.data(forKey: key) else {
            return nil
        }

        return try? JSONDecoder().decode(
            WeatherSummary.self,
            from: data
        )
    }

    static func clear() {
        UserDefaults(suiteName: groupID)?
            .removeObject(forKey: key)
    }
}
