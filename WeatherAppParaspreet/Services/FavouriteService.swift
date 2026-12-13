import Foundation

class FavouriteService {

    private let key = "favouriteCity"

    func save(_ city: City) {
        if let data = try? JSONEncoder().encode(city) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }

    func load() -> City? {
        guard let data = UserDefaults.standard.data(
            forKey: key
        ) else {
            return nil
        }

        return try? JSONDecoder().decode(City.self, from: data)
    }

    func remove() {
        UserDefaults.standard.removeObject(forKey: key)
    }
}
