//
//  LoginView.swift
//  Glasscast
//
//  Created by Apple on 17/01/26.
//

import Foundation
import SwiftUI

struct LoginView: View {

    @StateObject private var viewModel = LoginViewModel()

    var body: some View {
        VStack(spacing: 20) {

            Text("Glasscast")
                .font(.largeTitle)
                .fontWeight(.bold)

            TextField("Email", text: $viewModel.email)
                .textInputAutocapitalization(.never)
                .keyboardType(.emailAddress)
                .padding()
                .background(.gray.opacity(0.1))
                .cornerRadius(10)

            SecureField("Password", text: $viewModel.password)
                .padding()
                .background(.gray.opacity(0.1))
                .cornerRadius(10)

            if let error = viewModel.errorMessage {
                Text(error)
                    .foregroundColor(.red)
                    .font(.footnote)
            }

            Button {
                viewModel.login()
            } label: {
                if viewModel.isLoading {
                    ProgressView()
                } else {
                    Text("Login")
                }
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
            .disabled(viewModel.isLoading)

        }
        .padding()
        .fullScreenCover(isPresented: $viewModel.isLoggedIn) {
            HomeView()
        }
    }
}
