import SwiftUI

struct CurrentWeatherView: View {

    let city: City
    let weather: WeatherResponse

    var body: some View {
        VStack(spacing: 12) {

            Text(city.name)
                .font(.largeTitle)
                .bold()

            Text(city.fullName)
                .font(.caption)

            Image(systemName: WeatherIcon.symbol(
                for: weather.current.weather_code
            ))
            .font(.system(size: 65))
            .symbolRenderingMode(.multicolor)

            Text(WeatherIcon.temperature(
                weather.current.temperature_2m
            ))
            .font(.system(size: 60, weight: .light))

            Text(WeatherIcon.description(
                for: weather.current.weather_code
            ))
            .font(.headline)

            Text("Feels like \(WeatherIcon.temperature(weather.current.apparent_temperature))")

            HStack(spacing: 20) {
                Text("H: \(WeatherIcon.temperature(weather.daily.temperature_2m_max.first ?? nil))")
                Text("L: \(WeatherIcon.temperature(weather.daily.temperature_2m_min.first ?? nil))")
            }

            Divider()

            HStack {
                VStack {
                    Image(systemName: "humidity")
                    Text("Humidity")
                    Text(weather.current.relative_humidity_2m.map {
                        "\($0)%"
                    } ?? "N/A")
                }

                Spacer()

                VStack {
                    Image(systemName: "wind")
                    Text("Wind")
                    Text(weather.current.wind_speed_10m.map {
                        String(format: "%.1f km/h", $0)
                    } ?? "N/A")
                }
            }
            .font(.subheadline)
        }
        .foregroundStyle(.white)
        .padding(25)
        .frame(maxWidth: .infinity)
        .background(
            LinearGradient(
                colors: [.blue, .indigo],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ),
            in: RoundedRectangle(cornerRadius: 22)
        )
    }
}
