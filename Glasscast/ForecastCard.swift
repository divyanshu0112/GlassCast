//
//  ForecastView.swift
//  Glasscast
//
//  Created by Apple on 18/01/26.
//

import SwiftUI

struct ForecastView: View {

    let lat: Double
    let lon: Double

    @StateObject private var viewModel = ForecastViewModel()

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {

            Text("5-Day Forecast")
                .font(.title3)
                .fontWeight(.semibold)

            if viewModel.isLoading {
                ProgressView()
            } else if let error = viewModel.errorMessage {
                Text(error).foregroundColor(.red)
            } else {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 16) {
                        ForEach(viewModel.forecasts) { item in
                            ForecastCard(forecast: item)
                        }
                    }
                }
            }
        }
        .onAppear {
            viewModel.fetchForecast(lat: lat, lon: lon)
        }
    }
}
