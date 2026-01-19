//
//  CitySearchView.swift
//  Glasscast
//
//  Created by Apple on 18/01/26.
//

import SwiftUI

struct CitySearchView: View {

    @StateObject private var viewModel = CitySearchViewModel()

    var body: some View {
        NavigationStack {
            VStack {

                // Search Bar
                TextField("Search city", text: $viewModel.searchText)
                    .padding()
                    .background(.ultraThinMaterial)
                    .cornerRadius(16)
                    .padding()
                    .onSubmit {
                        viewModel.searchCities()
                    }

                if viewModel.isLoading {
                    ProgressView("Searching...")
                }

                // Results
                List(viewModel.cities) { city in
                    Button {
                        Task {
                            await viewModel.saveCity(city)
                        }
                    } label: {
                        VStack(alignment: .leading) {
                            Text(city.name)
                                .font(.headline)
                            Text(city.country)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                }
                .listStyle(.plain)

                if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                }

                Spacer()
            }
            .navigationTitle("Add City")
        }
    }
}

#Preview {
    CitySearchView()
}
