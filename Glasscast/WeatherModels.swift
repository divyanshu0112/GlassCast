//
//  WeatherModels.swift
//  Glasscast
//
//  Created by Apple on 18/01/26.
//

import Foundation

struct WeatherResponse: Decodable {
    let name: String
    let main: Main
    let weather: [Weather]
}

struct Main: Decodable {
    let temp: Double
    let temp_min: Double
    let temp_max: Double
}

struct Weather: Decodable {
    let main: String
    let description: String
    let icon: String
}

