import WidgetKit
import SwiftUI

struct WeatherEntry: TimelineEntry {
    let date: Date
    let summary: WeatherSummary
    let hasData: Bool
}

struct WeatherProvider: TimelineProvider {

    func placeholder(in context: Context) -> WeatherEntry {
        WeatherEntry(
            date: Date(),
            summary: .placeholder,
            hasData: false
        )
    }

    func getSnapshot(
        in context: Context,
        completion: @escaping (WeatherEntry) -> Void
    ) {
        completion(makeEntry())
    }

    func getTimeline(
        in context: Context,
        completion: @escaping (Timeline<WeatherEntry>) -> Void
    ) {

        let entry = makeEntry()

        let nextUpdate = Date().addingTimeInterval(30 * 60)

        let timeline = Timeline(
            entries: [entry],
            policy: .after(nextUpdate)
        )

        completion(timeline)
    }

    private func makeEntry() -> WeatherEntry {

        let summary = SharedWeatherStore.load()

        return WeatherEntry(
            date: Date(),
            summary: summary ?? .placeholder,
            hasData: summary != nil
        )
    }
}

struct WeatherWidgetView: View {

    let entry: WeatherEntry

    @Environment(\.widgetFamily) private var family

    var body: some View {

        VStack(alignment: .leading, spacing: 5) {

            Text(entry.summary.city)
                .font(.headline)
                .lineLimit(1)

            HStack {
                Image(systemName: entry.summary.symbol)
                    .font(.system(size: 28))
                    .symbolRenderingMode(.multicolor)

                Text(entry.summary.temperature)
                    .font(.system(size: 32, weight: .light))
            }

            Text(entry.summary.condition)
                .font(.caption)
                .lineLimit(2)

            Spacer(minLength: 0)

            if entry.hasData {

                if family == .systemMedium {
                    Text("Air quality: \(entry.summary.airQuality)")
                        .font(.caption)
                }

                Text("Updated " +
                     entry.summary.updated.formatted(
                        date: .omitted,
                        time: .shortened
                     ))
                    .font(.caption2)
                    .foregroundStyle(.secondary)

            } else {
                Text("No weather data")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
        }
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity,
            alignment: .leading
        )
        .containerBackground(for: .widget) {
            LinearGradient(
                colors: [
                    Color.blue.opacity(0.2),
                    Color.indigo.opacity(0.1)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        }
    }
}

@main
struct WeatherWidget: Widget {

    let kind = "WeatherWidget"

    var body: some WidgetConfiguration {

        StaticConfiguration(
            kind: kind,
            provider: WeatherProvider()
        ) { entry in
            WeatherWidgetView(entry: entry)
        }
        .configurationDisplayName("Weather Companion")
        .description("View your selected city's weather.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}
