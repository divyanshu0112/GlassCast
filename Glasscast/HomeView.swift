//
//  HomeView.swift
//  Glasscast
//
//  Created by Apple on 18/01/26.
//

import SwiftUI

struct HomeView: View {

    @StateObject private var viewModel = HomeViewModel()
    @State private var animateCloud = false

    var body: some View {
        NavigationStack {
            ZStack {
                // MARK: - Dynamic Background Gradient
                LinearGradient(
                    colors: viewModel.backgroundGradient,
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                // MARK: - Floating Weather Icon (Animated)
                Image(systemName: "cloud.sun.fill") // optional: adjust based on weather
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200, height: 200)
                    .opacity(0.15)
                    .rotationEffect(.degrees(20))
                    .offset(x: animateCloud ? -150 : 150, y: -150)
                    .animation(.linear(duration: 40).repeatForever(autoreverses: false), value: animateCloud)
                    .onAppear { animateCloud = true }

                // MARK: - Foreground ScrollView
                ScrollView {
                    VStack(spacing: 24) {

                        // MARK: - Current Weather
                        if viewModel.isLoading {
                            ProgressView("Loading weather...")
                                .padding(.top, 40)
                        } else {
                            if #available(iOS 26.0, *) {
                                VStack(spacing: 8) {
                                    Text(viewModel.cityName)
                                        .font(.largeTitle)
                                        .fontWeight(.semibold)
                                    
                                    Text(viewModel.temperature)
                                        .font(.system(size: 72, weight: .bold))
                                    
                                    Text(viewModel.condition)
                                        .font(.title3)
                                    
                                    Text(viewModel.highLow)
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                }
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(.ultraThinMaterial)
                                .cornerRadius(28)
                                .glassEffect()
                            } else {
                                // Fallback on earlier versions
                            }
                        }

                        // MARK: - Error
                        if let error = viewModel.errorMessage {
                            Text(error)
                                .foregroundColor(.red)
                        }

                        // MARK: - 5-Day Forecast
                        ForecastView(
                            lat: viewModel.lat,
                            lon: viewModel.lon
                        )

                        Spacer()
                    }
                    .padding()
                }
                // MARK: - Pull to Refresh
                .refreshable {
                    viewModel.fetchWeather()
                }
            }
            .navigationTitle("Glasscast")
            .toolbar {
                // MARK: - Settings Button
                NavigationLink {
                    SettingsView()
                } label: {
                    Image(systemName: "gearshape.fill")
                }
            }
            .onAppear {
                viewModel.fetchWeather()
            }
        }
    }
}

// MARK: - Background Gradient Based on Weather
extension HomeViewModel {
    var backgroundGradient: [Color] {
        switch condition.lowercased() {
        case "clear":
            return [Color.yellow.opacity(0.5), Color.blue.opacity(0.3)]
        case "clouds":
            return [Color.gray.opacity(0.5), Color.blue.opacity(0.3)]
        case "rain":
            return [Color.blue.opacity(0.6), Color.gray.opacity(0.4)]
        default:
            return [Color.blue.opacity(0.5), Color.white.opacity(0.3)]
        }
    }
}
