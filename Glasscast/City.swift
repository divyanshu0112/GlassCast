//
//  City.swift
//  Glasscast
//
//  Created by Apple on 18/01/26.
//

import Foundation

struct City: Identifiable, Decodable {
    let id = UUID()
    let name: String
    let lat: Double
    let lon: Double
    let country: String
}
