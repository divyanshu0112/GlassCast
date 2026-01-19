//
//  WeatherService.swift
//  Glasscast
//
//  Created by Apple on 18/01/26.
//

import Foundation

protocol WeatherServiceProtocol {
    func fetchWeather(city: String) async throws -> WeatherResponse
}

final class WeatherService: WeatherServiceProtocol {

    func fetchWeather(city: String) async throws -> WeatherResponse {
        let cityEncoded = city.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? city

        let urlString =
        "https://api.openweathermap.org/data/2.5/weather?q=\(cityEncoded)&units=metric&appid=\(AppConfig.weatherAPIKey)"

        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode(WeatherResponse.self, from: data)
    }
}
