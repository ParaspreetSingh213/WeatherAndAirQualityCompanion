import SwiftUI

struct CitySearchView: View {

    @ObservedObject var viewModel: WeatherViewModel

    var body: some View {
        VStack(spacing: 12) {

            HStack {
                TextField("Enter city name", text: $viewModel.searchText)
                    .textFieldStyle(.roundedBorder)
                    .onSubmit {
                        Task {
                            await viewModel.searchCities()
                        }
                    }

                Button {
                    Task {
                        await viewModel.searchCities()
                    }
                } label: {
                    Image(systemName: "magnifyingglass")
                        .padding(5)
                }
                .buttonStyle(.borderedProminent)
            }

            if viewModel.isSearching {
                ProgressView("Searching cities...")
            }

            ForEach(viewModel.cities) { city in
                Button {
                    viewModel.selectCity(city)
                } label: {
                    HStack {
                        Image(systemName: "location.circle")
                            .foregroundStyle(.blue)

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
                    .padding()
                    .background(
                        Color.gray.opacity(0.1),
                        in: RoundedRectangle(cornerRadius: 12)
                    )
                }
                .buttonStyle(.plain)
            }
        }
    }
}
