import SwiftUI

struct AirQualityView: View {

    let airQuality: AirQuality

    var aqiColor: Color {
        guard let aqi = airQuality.us_aqi, aqi >= 0 else {
            return .gray
        }

        switch aqi {
        case 0...50:
            return .green
        case 51...100:
            return .yellow
        case 101...150:
            return .orange
        case 151...200:
            return .red
        case 201...300:
            return .purple
        default:
            return .brown
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 15) {

            Label("Air Quality", systemImage: "aqi.medium")
                .font(.headline)

            Text("US Air Quality Index")
                .font(.caption)
                .foregroundStyle(.secondary)

            HStack {
                Text(airQuality.us_aqi.map {
                    $0 >= 0 ? String($0) : "N/A"
                } ?? "N/A")
                    .font(.system(size: 42, weight: .bold))

                Spacer()

                Text(airQuality.category)
                    .font(.subheadline)
                    .bold()
            }
            .foregroundStyle(aqiColor)

            if let aqi = airQuality.us_aqi, aqi >= 0 {
                ProgressView(
                    value: Double(min(aqi, 500)),
                    total: 500
                )
                .tint(aqiColor)
            }

            Divider()

            HStack {
                VStack(alignment: .leading, spacing: 5) {
                    Text("PM2.5")
                        .font(.caption)

                    Text(pollutant(airQuality.pm2_5))
                        .bold()
                }

                Spacer()

                VStack(alignment: .leading, spacing: 5) {
                    Text("PM10")
                        .font(.caption)

                    Text(pollutant(airQuality.pm10))
                        .bold()
                }
            }

            Text("Source: CAMS / Open-Meteo")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            Color.gray.opacity(0.1),
            in: RoundedRectangle(cornerRadius: 20)
        )
    }

    func pollutant(_ value: Double?) -> String {
        guard let value, value >= 0 else { return "N/A" }
        return String(format: "%.1f µg/m³", value)
    }
}
