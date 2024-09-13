import Foundation
import CoreLocation

struct WeatherResponse: Decodable {
    struct Main: Decodable {
        let temp: Double
    }

    let main: Main
    let name: String
}

class WeatherService {
    // Replace with your real API key
    private let apiKey = "1eccfeca6f8e40cf107bd758b30f49e7"

    func fetchWeather(for location: CLLocation) async throws -> WeatherResponse {
        let latitude = location.coordinate.latitude
        let longitude = location.coordinate.longitude

        guard let url = URL(
            string: "https://api.openweathermap.org/data/2.5/weather?lat=\(latitude)&lon=\(longitude)&appid=\(apiKey)&units=metric"
        ) else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode(WeatherResponse.self, from: data)
    }
}

