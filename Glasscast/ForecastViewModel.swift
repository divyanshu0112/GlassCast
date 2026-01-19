//
//  ForecastViewModel.swift
//  Glasscast
//
//  Created by Apple on 18/01/26.
//

//import Foundation
//
//@MainActor
//class ForecastViewModel: ObservableObject {
//
//    @Published var forecast: [ForecastDay] = []
//    @Published var isLoading = false
//    @Published var errorMessage: String?
//
//    private let apiKey = "f2b8003f402687bf399a1930f3462721"
//
//    func fetch5DayForecast(lat: Double, lon: Double) {
//
//        isLoading = true
//        errorMessage = nil
//
//        let urlString =
//        "https://api.openweathermap.org/data/2.5/forecast?lat=\(lat)&lon=\(lon)&units=metric&appid=\(apiKey)"
//
//        guard let url = URL(string: urlString) else { return }
//
//        Task {
//            do {
//                let (data, _) = try await URLSession.shared.data(from: url)
//                let response = try JSONDecoder().decode(ForecastResponse.self, from: data)
//
//                self.forecast = self.process(response.list)
//                self.isLoading = false
//            } catch {
//                self.errorMessage = "Failed to load forecast"
//                self.isLoading = false
//            }
//        }
//    }
//
//    // Convert 3-hour data → daily
//    private func process(_ list: [ForecastItem]) -> [ForecastDay] {
//
//        let grouped = Dictionary(grouping: list) {
//            Date(timeIntervalSince1970: $0.dt).formatted(.dateTime.day())
//        }
//
//        return grouped.prefix(5).map { day, items in
//            let min = items.map { $0.main.temp_min }.min() ?? 0
//            let max = items.map { $0.main.temp_max }.max() ?? 0
//            let condition = items.first?.weather.first?.main ?? "-"
//
//            return ForecastDay(
//                date: day,
//                minTemp: "\(Int(min))°",
//                maxTemp: "\(Int(max))°",
//                condition: condition
//            )
//        }
//    }
//}
import Foundation

@MainActor
class ForecastViewModel: ObservableObject {

    // Published variables for UI
    @Published var forecasts: [ForecastItem] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private let apiKey = AppConfig.weatherAPIKey

    // MARK: - Fetch 5-Day Forecast
    func fetchForecast(lat: Double, lon: Double) {
        isLoading = true
        errorMessage = nil

        // Temperature unit from AppSettings
        let unit = AppSettings.shared.temperatureUnit.apiValue

        // OpenWeatherMap 5-day / 3-hour API
        let urlString =
        "https://api.openweathermap.org/data/2.5/forecast?lat=\(lat)&lon=\(lon)&units=\(unit)&appid=\(apiKey)"

        guard let url = URL(string: urlString) else {
            errorMessage = "Invalid forecast URL"
            isLoading = false
            return
        }

        print("Fetching forecast for lat: \(lat), lon: \(lon)")

        Task {
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                let response = try JSONDecoder().decode(ForecastResponse.self, from: data)

                print("Forecast total items:", response.list.count)

                self.forecasts = Array(response.list.prefix(5))

                self.isLoading = false

            } catch {
                self.errorMessage = "Failed to load forecast"
                print("Forecast error:", error)
                self.isLoading = false
            }
        }
    }
}
