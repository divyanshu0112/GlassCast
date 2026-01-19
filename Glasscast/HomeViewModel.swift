//
//  HomeViewModel.swift
//  Glasscast
//
//  Created by Apple on 18/01/26.
//


import Foundation
import Combine

@MainActor
class HomeViewModel: ObservableObject {

    // MARK: - UI State
    @Published var cityName: String = "Delhi"
    @Published var temperature: String = "--"
    @Published var condition: String = ""
    @Published var highLow: String = ""
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    // MARK: - Location
    @Published var lat: Double = 28.6139
    @Published var lon: Double = 77.2090

    private let apiKey = AppConfig.weatherAPIKey
    private var cancellables = Set<AnyCancellable>()

    init() {
        // Listen for temperature unit changes
        AppSettings.shared.$temperatureUnit
            .sink { [weak self] _ in
                self?.fetchWeather()
            }
            .store(in: &cancellables)
    }

    // MARK: - Fetch Weather
    func fetchWeather() {
        isLoading = true
        errorMessage = nil

        let unit = AppSettings.shared.temperatureUnit.apiValue

        let urlString =
        "https://api.openweathermap.org/data/2.5/weather?lat=\(lat)&lon=\(lon)&units=\(unit)&appid=\(apiKey)"

        guard let url = URL(string: urlString) else {
            errorMessage = "Invalid URL"
            isLoading = false
            return
        }

        Task {
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                let response = try JSONDecoder().decode(WeatherResponse.self, from: data)

                cityName = response.name
                condition = response.weather.first?.main ?? ""

                let symbol = AppSettings.shared.temperatureUnit.symbol
                temperature = "\(Int(response.main.temp))\(symbol)"
                highLow =
                "H:\(Int(response.main.temp_max))\(symbol)  L:\(Int(response.main.temp_min))\(symbol)"

                isLoading = false
            } catch {
                errorMessage = "Failed to load weather"
                isLoading = false
            }
        }
    }
}
