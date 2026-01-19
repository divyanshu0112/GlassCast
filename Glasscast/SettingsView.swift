//
//  SettingsView.swift
//  Glasscast
//
//  Created by Apple on 18/01/26.
//

import SwiftUI

struct SettingsView: View {

    @StateObject private var viewModel = SettingsViewModel()
    @Environment(\.dismiss) var dismiss // To close view after logout
    @State private var showLogin = false  // To navigate to login screen if needed

    var body: some View {
        Form {

            Section("Temperature Unit") {
                Picker("Unit", selection: $viewModel.selectedUnit) {
                    Text("Celsius (°C)").tag(TemperatureUnit.celsius)
                    Text("Fahrenheit (°F)").tag(TemperatureUnit.fahrenheit)
                }
                .pickerStyle(.segmented)
            }

            Section {
                Button(role: .destructive) {
                    Task {
                        let success = await viewModel.logout()
                        if success {
                            // Navigate to LoginView or dismiss
                            showLogin = true
                        }
                    }
                } label: {
                    Text("Logout")
                        .frame(maxWidth: .infinity, alignment: .center)
                }
            }
        }
        .navigationTitle("Settings")
        .fullScreenCover(isPresented: $showLogin) {
            LoginView() // Replace with your actual login screen
        }
    }
}
