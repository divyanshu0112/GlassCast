//
//  ForecastResponse.swift
//  Glasscast
//
//  Created by Apple on 18/01/26.
//

import Foundation

struct ForecastResponse: Codable {
    let list: [ForecastItem]
}

struct ForecastItem: Codable, Identifiable {
    let dt: TimeInterval
    let main: ForecastMain
    let weather: [WeatherCondition]

    var id: TimeInterval { dt }

    var date: Date {
        Date(timeIntervalSince1970: dt)
    }
}

struct ForecastMain: Codable {
    let temp: Double
}
