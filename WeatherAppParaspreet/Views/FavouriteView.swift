import SwiftUI

struct FavouriteView: View {

    @ObservedObject var viewModel: WeatherViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            Label("Favourite City", systemImage: "star.fill")
                .font(.headline)
                .foregroundStyle(.orange)

            if let city = viewModel.favouriteCity {

                Button {
                    viewModel.openFavourite()
                } label: {
                    HStack {
                        VStack(alignment: .leading) {
                            Text(city.name)
                                .font(.headline)

                            Text(city.fullName)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }

                        Spacer()

                        Image(systemName: "chevron.right")
                    }
                }
                .buttonStyle(.plain)

            } else {
                Text("No favourite city saved.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            if let selected = viewModel.selectedCity {

                Button {
                    viewModel.toggleFavourite()
                } label: {
                    Label(
                        viewModel.favouriteCity?.id == selected.id
                            ? "Remove Favourite"
                            : "Save \(selected.name) as Favourite",
                        systemImage:
                            viewModel.favouriteCity?.id == selected.id
                            ? "star.slash"
                            : "star"
                    )
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
                .tint(.orange)
            }
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            Color.orange.opacity(0.08),
            in: RoundedRectangle(cornerRadius: 20)
        )
    }
}
