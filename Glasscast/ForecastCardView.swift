//
//  ForecastCardView.swift
//  Glasscast
//
//  Created by Apple on 18/01/26.
//
import SwiftUI

struct ForecastCard: View {

    let forecast: ForecastItem

    var body: some View {
        if #available(iOS 26.0, *) {
            VStack(spacing: 8) {
                
                Text(forecast.date, format: .dateTime.weekday())
                    .font(.headline)
                
                Text("\(Int(forecast.main.temp))\(AppSettings.shared.temperatureUnit.symbol)")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text(forecast.weather.first?.main ?? "")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            .padding()
            .frame(width: 120)
            .background(.ultraThinMaterial)
            .cornerRadius(24)
            .glassEffect()
        } else {
            // Fallback on earlier versions
        }
    }
}
