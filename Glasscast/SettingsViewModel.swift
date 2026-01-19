//
//  SettingsViewModel.swift
//  Glasscast
//
//  Created by Apple on 18/01/26.
//

import Foundation
import SwiftUI
import Supabase

@MainActor
class SettingsViewModel: ObservableObject {

    @Published var selectedUnit: TemperatureUnit {
        didSet {
            AppSettings.shared.temperatureUnit = selectedUnit
        }
    }

    init() {
        selectedUnit = AppSettings.shared.temperatureUnit
    }

    // Logout function
    func logout() async -> Bool {
        do {
            try await supabase.auth.signOut()
            return true
        } catch {
            print("Logout failed:", error.localizedDescription)
            return false
        }
    }
}
