//
//  ForecastDay.swift
//  Glasscast
//
//  Created by Apple on 18/01/26.
//

import Foundation

struct ForecastDay: Identifiable {
    let id = UUID()
    let date: String
    let minTemp: String
    let maxTemp: String
    let condition: String
}
