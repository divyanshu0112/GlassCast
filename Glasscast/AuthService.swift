//
//  AuthService.swift
//  Glasscast
//
//  Created by Apple on 17/01/26.
//

import Supabase

final class AuthService: AuthServiceProtocol {

    private let client = SupabaseClientProvider.shared

    func login(email: String, password: String) async throws {
        try await client.auth.signIn(
            email: email,
            password: password
        )
    }
}
