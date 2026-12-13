import SwiftUI

struct ForecastView: View {

    let hours: [ForecastHour]

    var body: some View {
        VStack(alignment: .leading, spacing: 15) {

            Label("Hourly Forecast", systemImage: "clock")
                .font(.headline)

            Text("Next 8 hours · City local time")
                .font(.caption)
                .foregroundStyle(.secondary)

            if hours.isEmpty {
                Text("Forecast unavailable")
                    .foregroundStyle(.secondary)
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {

                    ForEach(hours) { hour in
                        VStack(spacing: 10) {

                            Text(hour.time)
                                .font(.caption)
                                .bold()

                            Image(systemName: WeatherIcon.symbol(
                                for: hour.weatherCode
                            ))
                            .font(.title2)
                            .symbolRenderingMode(.multicolor)

                            Text(WeatherIcon.temperature(
                                hour.temperature
                            ))
                            .font(.headline)

                            Text(WeatherIcon.description(
                                for: hour.weatherCode
                            ))
                            .font(.caption2)
                            .multilineTextAlignment(.center)

                            Label(
                                hour.precipitation.map {
                                    "\($0)%"
                                } ?? "N/A",
                                systemImage: "drop.fill"
                            )
                            .font(.caption)
                            .foregroundStyle(.blue)
                        }
                        .frame(width: 85, height: 145)
                        .padding(8)
                        .background(
                            Color.blue.opacity(0.08),
                            in: RoundedRectangle(cornerRadius: 15)
                        )
                    }
                }
            }

            Text("Precipitation probability shown as %")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .padding(20)
        .background(
            Color.gray.opacity(0.1),
            in: RoundedRectangle(cornerRadius: 20)
        )
    }
}
