//
//  CitySearchViewModel.swift
//  Glasscast
//
//  Created by Apple on 18/01/26.
//

import Foundation
import Supabase

@MainActor
class CitySearchViewModel: ObservableObject {

    @Published var searchText = ""
    @Published var cities: [City] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let apiKey = "YOUR_OPENWEATHER_API_KEY"
    private let supabase = SupabaseManager.shared.client

    // MARK: - Search City
    func searchCities() {
        guard !searchText.isEmpty else { return }

        isLoading = true
        errorMessage = nil

        let query = searchText.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        let urlString =
        "https://api.openweathermap.org/geo/1.0/direct?q=\(query)&limit=5&appid=\(apiKey)"

        guard let url = URL(string: urlString) else { return }

        Task {
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                self.cities = try JSONDecoder().decode([City].self, from: data)
                self.isLoading = false
            } catch {
                self.errorMessage = "Failed to search cities"
                self.isLoading = false
            }
        }
    }
    
    func saveCity(_ city: City) async {
        do {
            let user = try await supabase.auth.session.user

            let insertData = FavoriteCityInsert(
                user_id: user.id,
                city_name: city.name,
                lat: city.lat,
                lon: city.lon
            )

            try await supabase
                .from("favorite_cities")
                .insert(insertData)
                .execute()

            print("✅ City saved successfully")

        } catch {
            print("❌ Supabase Save Error:", error.localizedDescription)
        }
    }

}
