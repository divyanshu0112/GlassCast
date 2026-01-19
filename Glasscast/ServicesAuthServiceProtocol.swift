//
//  Services:AuthServiceProtocol.swift
//  Glasscast
//
//  Created by Apple on 17/01/26.
//

import Foundation

protocol AuthServiceProtocol {
    func login(email: String, password: String) async throws
}
