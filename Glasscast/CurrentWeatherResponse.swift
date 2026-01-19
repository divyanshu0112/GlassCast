//
//  CurrentWeatherResponse.swift
//  Glasscast
//
//  Created by Apple on 18/01/26.
//

import Foundation
struct MainWeather: Codable {
    let temp: Double
    let temp_min: Double
    let temp_max: Double
}

struct WeatherCondition: Codable {
    let main: String
}
