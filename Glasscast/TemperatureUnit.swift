//
//  TemperatureUnit.swift
//  Glasscast
//
//  Created by Apple on 18/01/26.
//

import Foundation

enum TemperatureUnit: String {
    case celsius
    case fahrenheit

    var symbol: String {
        self == .celsius ? "°C" : "°F"
    }

    var apiValue: String {
        self == .celsius ? "metric" : "imperial"
    }
}
