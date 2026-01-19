//
//  AppSettings.swift
//  Glasscast
//
//  Created by Apple on 19/01/26.
//

import Foundation

class AppSettings: ObservableObject {

    static let shared = AppSettings()

    @Published var temperatureUnit: TemperatureUnit {
        didSet {
            UserDefaults.standard.set(temperatureUnit.rawValue, forKey: "temperatureUnit")
        }
    }

    private init() {
        let saved = UserDefaults.standard.string(forKey: "temperatureUnit")
        temperatureUnit = TemperatureUnit(rawValue: saved ?? "") ?? .celsius
    }
}
